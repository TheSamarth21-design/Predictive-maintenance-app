import OpenAI from "openai";
import "dotenv/config";

const client = new OpenAI({
  apiKey: process.env.OPENROUTER_API_KEY,
  baseURL: process.env.OPENROUTER_BASE_URL,
});

async function main() {
  const completion = await client.chat.completions.create({
    model: process.env.OPENROUTER_MODEL,
    messages: [
      {
        role: "user",
        content: "Hello! Tell me that OpenRouter is working."
      }
    ],
  });

  console.log(completion.choices[0].message.content);
}

main().catch(console.error);