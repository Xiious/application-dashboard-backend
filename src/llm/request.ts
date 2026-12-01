export async function llmFormat(prompt: string, textToSend: string) {
  const url = 'https://api.groq.com/openai/v1/chat/completions';

  try {
    const reponse = await fetch(url, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        authorization: 'Bearer ' + process.env.GROQ_API_KEY,
      },
      body: JSON.stringify({
        model: 'llama-3.3-70b-versatile',
        messages: [
          {
            role: 'system',
            content: prompt,
          },
          {
            role: 'user',
            content: textToSend,
          },
        ],
        response_format: { type: 'json_object' },
        temperature: 0.4,
      }),
    });

    if (!reponse.ok) {
      throw new Error(`Statut de réponse : ${reponse.status}`);
    }

    const resultat = await reponse.json();
    console.log(resultat);
    return resultat.choices[0].message.content;
  } catch (error: any) {
    console.error(error.message);
  }
}
