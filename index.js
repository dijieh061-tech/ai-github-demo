import fs from 'fs';
import dotenv from 'dotenv';
import OpenAI from 'openai';

dotenv.config();

const openaiKey = process.env.OPENAI_API_KEY;
if (!openaiKey) {
  console.error('Missing OPENAI_API_KEY in .env');
  process.exit(1);
}

const openai = new OpenAI({ apiKey: openaiKey });

async function main() {
  const response = await openai.responses.create({
    model: 'gpt-4.1-mini',
    input: 'Write a short README for an AI + GitHub demo project.'
  });

  console.log('AI response:');
  console.log(response.output[0].content[0].text);
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
