import { Injectable } from '@nestjs/common';
import { CreateCvDto } from './dto/create-cv.dto';
import { UpdateCvDto } from './dto/update-cv.dto';
import { PrismaService } from '../prisma/prisma.service';
import { cv_interactif, Prisma, PrismaClient } from '@prisma/client';
import { DefaultArgs } from '@prisma/client/runtime/client';

export const cvSelect: Prisma.cv_interactifSelect = {
  id: true,
  title: true,
  visibility: true,
  share_link: true,
  user_id: true,
  created_at: true,
  updated_at: true,
};

export const cvFullSelect: Prisma.cv_interactifSelect = {
  id: true,
  title: true,
  visibility: true,
  share_link: true,
  user_id: true,
  created_at: true,
  updated_at: true,
  cv_has_formation: {
    include: {
      formation: true,
    },
  },
  cv_has_experience: {
    include: {
      experience: true,
    },
  },
  cv_has_skill: {
    include: {
      skill: true,
    },
  },
};

interface cvItem {
  id?: string;
  title?: string;
  content?: string | null;
}

@Injectable()
export class CvService {
  constructor(private readonly prisma: PrismaService) {}

  async create(createCvDto: CreateCvDto, userId: string) {
    return this.prisma.$transaction(async (tx) => {
      const cv = await tx.cv_interactif.create({
        data: {
          title: createCvDto.title,
          visibility: createCvDto.visibility,
          user: { connect: { id: userId } },
        },
      });

      await this._syncCvCategory(
        tx,
        cv.id,
        userId,
        createCvDto.experiences || [],
        [],
        'experience',
        'cv_has_experience',
      );
      await this._syncCvCategory(
        tx,
        cv.id,
        userId,
        createCvDto.formations || [],
        [],
        'formation',
        'cv_has_formation',
      );
      await this._syncCvCategory(
        tx,
        cv.id,
        userId,
        createCvDto.skills || [],
        [],
        'skill',
        'cv_has_skill',
      );

      return tx.cv_interactif.findUniqueOrThrow({
        where: { id: cv.id },
        include: {
          cv_has_experience: { include: { experience: true } },
          cv_has_formation: { include: { formation: true } },
          cv_has_skill: { include: { skill: true } },
        },
      });
    });
  }

  async findAll(userId: string) {
    return this.prisma.cv_interactif.findMany({
      where: { user_id: userId },
      select: cvSelect,
    });
  }

  async findOne(id: string, userId: string) {
    return this.prisma.cv_interactif.findUniqueOrThrow({
      where: { id, user_id: userId },
      select: cvFullSelect,
    });
  }

  async update(id: string, updateCvDto: UpdateCvDto, userId: string) {
    await this.prisma.cv_interactif.findFirstOrThrow({
      // count
      where: { id, user_id: userId },
    });
    return this.prisma.$transaction(async (tx) => {
      await tx.cv_interactif.update({
        where: { id },
        data: {
          title: updateCvDto.title,
          visibility: updateCvDto.visibility,
          share_link: updateCvDto.share_link,
        },
      });

      const actualExpIds = await this._getActualIdsAndRemove(
        tx,
        id,
        updateCvDto.experiences,
        'cv_has_experience',
        'experience_id',
      );
      if (updateCvDto.experiences) {
        await this._syncCvCategory(
          tx,
          id,
          userId,
          updateCvDto.experiences,
          actualExpIds,
          'experience',
          'cv_has_experience',
        );
      }

      const actualFormIds = await this._getActualIdsAndRemove(
        tx,
        id,
        updateCvDto.formations,
        'cv_has_formation',
        'formation_id',
      );
      if (updateCvDto.formations) {
        await this._syncCvCategory(
          tx,
          id,
          userId,
          updateCvDto.formations,
          actualFormIds,
          'formation',
          'cv_has_formation',
        );
      }
      const actualSkillIds = await this._getActualIdsAndRemove(
        tx,
        id,
        updateCvDto.skills,
        'cv_has_skill',
        'skill_id',
      );
      if (updateCvDto.skills) {
        await this._syncCvCategory(
          tx,
          id,
          userId,
          updateCvDto.skills,
          actualSkillIds,
          'skill',
          'cv_has_skill',
        );
      }
      return tx.cv_interactif.findUnique({
        where: { id },
        select: cvFullSelect,
      });
    });
  }

  async remove(id: string, user_id: string): Promise<cv_interactif> {
    return this.prisma.cv_interactif.delete({ where: { id, user_id } });
  }

  /*
   * On compare les ressources actuellement liées au CV avec celles envoyées par le front-end.
   * Si une ressource était liée mais n'est plus dans la nouvelle liste, on supprime le lien.
   * return un tableau contenant les IDs des ressources qui restent liées au CV.
   */
  private async _getActualIdsAndRemove<T extends cvItem>(
    tx: Omit<
      PrismaClient<Prisma.PrismaClientOptions, never, DefaultArgs>,
      '$connect' | '$disconnect' | '$on' | '$use' | '$extends'
    >,
    cvId: string,
    dtoItems: T[] | undefined, // La nouvelle liste (ex: les expériences) envoyée par le user (owner)
    joinTableName: string, // Nom de la table de jointure (ex: 'cv_has_experience')
    fkName: string, // Nom de la fk dans la table de jointure (ex: 'experience_id')
  ): Promise<string[]> {
    // 1. Si le front-end n'envoie rien pour cette catégorie, on s'arrête là.
    if (!dtoItems) return [];

    // 2. On récupère tous les liens qui existent deja dans la bdd pour ce CV.
    const links = await tx[joinTableName].findMany({
      where: { cv_id: cvId },
      select: { [fkName]: true },
    });

    // On extrait juste les IDs pour que ce soit plus simple à manipuler (ex: ['exp1', 'exp2'])
    const actualIds = links.map((link) => link[fkName]);

    // 3. On récupère uniquement les IDs des items envoyés par le front-end.
    // (On ignore ceux qui n'ont pas d'ID, car ce sont des nouvelles créations à venir).
    const dtoIds = dtoItems
      .map((item) => item.id)
      .filter((id) => id !== undefined);

    // 4. On filtre les IDs orphelins (ceux qui existe en bdd mais qui ne sont pas renvoyé par le front).
    // on les détache du CV.
    const idsToRemove = actualIds.filter((id) => !dtoIds.includes(id));

    // 5. Si on a trouvé des liens à supprimer, on les efface de la table de jointure.
    // On supprime que le lien, pas la ressource elle-même (elle reste dans la bdd).
    if (idsToRemove.length > 0) {
      await tx[joinTableName].deleteMany({
        where: {
          cv_id: cvId,
          [fkName]: { in: idsToRemove },
        },
      });
    }

    // 6. On retourne la liste des IDs qui étaient déjà en base.
    // Cela servira dans '_syncCvCategory' pour ne pas recréer de liens en double.
    return actualIds;
  }

  /*
   * Synchronise les ressources (création, mise à jour, ou liaison) pour un CV spécifique.
   * Intègre une logique "Anti-doublon" : si une ressource porte déjà ce titre dans la bibliothèque du user, elle est réutilisée au lieu d'être recréée.
   */
  private async _syncCvCategory(
    tx: any,
    cvId: string,
    userId: string,
    items: any[], // Les items envoyés par le front (avec ou sans ID)
    actualIds: string[], // Les IDs qui sont déjà liés au CV (fournis par _getActualIdsAndRemove)
    tableName: 'experience' | 'formation' | 'skill',
    joinTableName: 'cv_has_experience' | 'cv_has_formation' | 'cv_has_skill',
  ): Promise<void> {
    for (const item of items) {
      switch (true) {
        // =========================================================================
        // CAS 1 : L'item n'a pas d'ID. Le front demande une création.
        // =========================================================================
        case !item.id:
          // ETAPE 1A : Recherche Anti-doublon.
          // On vérifie si l'utilisateur possède déjà une ressource avec exactement le même titre.
          const existingResource = await tx[tableName].findFirst({
            where: {
              title: item.title,
              owner_id: userId,
            },
          });

          if (existingResource) {
            // ETAPE 1B : Doublon trouvé.
            // On ne recrée pas la ressource. On se contente de lier la ressource existante au CV.
            await tx[joinTableName].create({
              data: {
                cv_interactif: { connect: { id: cvId } },
                [tableName]: { connect: { id: existingResource.id } }, //trim
              },
            });

            // On en profite pour mettre à jour son contenu si le front a envoyé de nouvelles infos.
            await tx[tableName].update({
              where: { id: existingResource.id },
              data: { content: item.content ?? null },
            });
          } else {
            // ETAPE 1C : Aucun doublon.
            // On crée la ressource de A à Z et on la lie immédiatement au CV.
            await tx[joinTableName].create({
              data: {
                cv_interactif: { connect: { id: cvId } },
                [tableName]: {
                  create: {
                    title: item.title,
                    content: item.content ?? null,
                    owner: { connect: { id: userId } },
                  },
                },
              },
            });
          }
          break;

        // =========================================================================
        // CAS 2 : L'item a un ID et il est déjà lié à ce CV.
        // =========================================================================
        case item.id !== undefined && actualIds.includes(item.id):
          // Le lien existe déjà, donc on a juste besoin de mettre à jour le texte de la ressource.
          await tx[tableName].update({
            where: { id: item.id },
            data: { title: item.title, content: item.content ?? null },
          });
          break;

        // =========================================================================
        // CAS 3 : L'item a un ID mais il n'est pas encore lié à ce CV.
        // (Ex: l'utilisateur a pioché une ancienne compétence dans sa bibliothèque)
        // =========================================================================
        case item.id !== undefined && !actualIds.includes(item.id):
          // 1. On met à jour le texte de la ressource au cas où il l'aurait modifiée.
          await tx[tableName].update({
            where: { id: item.id },
            data: { title: item.title, content: item.content ?? null },
          });

          // 2. On crée le nouveau lien entre le CV actuel et cette ancienne ressource.
          await tx[joinTableName].create({
            data: {
              cv_interactif: {
                connect: { id: cvId },
              },
              [tableName]: { connect: { id: item.id } },
            },
          });

          break;

        default:
          break;
      }
    }
  }
}
