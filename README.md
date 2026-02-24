# CS3200-Assignment4
Generative AI Disclosure

I used gen AI to assist with this assignment. OpenAI ChatGPT (GPT-5.2 model) was used to help review the database schema, generate draft SQL query structures, and check for logical correctness and syntax issues in SQLite.

AI was used as a support tool for:
- Translating assignment questions into SQL logic
- Verifying JOIN relationships between tables
- Suggesting optimizations (use of GROUP BY, HAVING, DISTINCT, and window functions)
- Reviewing queries to ensure NULL values were excluded as required
All queries were manually reviewed, tested in SQLite, and modified as necessary to ensure correctness and alignment with the assignment requirements.

Examples of prompts used include:
- “Using this ERD, write a SQLite query to return the last names and emails of customers who made purchases. Do not include NULL values.”
- “How do I calculate total playlist length in hours and round to two decimals in SQLite?”
- “Write a query using at least three tables and a window function.”
- “How can I verify my SQL query works correctly in SQLite?”
