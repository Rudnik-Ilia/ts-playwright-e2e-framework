import { MailClient } from "../clients/email.client";
import { test as pagesTest } from "./pages.fixture";

interface WorkerFixtures {
  mailClient: MailClient;
}

export const test = pagesTest.extend<{}, WorkerFixtures>({
  mailClient: [
    async ({}, use) => {
      const apiKey = process.env.MAILSLURP_API_KEY?.trim();

      if (!apiKey) {
        throw new Error("MAILSLURP_API_KEY is required for tests that use the email fixture.");
      }

      await use(new MailClient(apiKey));
    },
    { scope: "worker" },
  ],
});

export { expect } from "@playwright/test";
