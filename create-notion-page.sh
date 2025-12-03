#!/bin/bash

# Notion API Configuration
API_KEY="ntn_F5690917902gP5fT2TzAfmqJwY5ql0129iViJwZlt610MT"
NOTION_VERSION="2022-06-28"

echo "🔍 Searching for 'Software AI Engineering Training' page..."

# Search for the parent page
SEARCH_RESULT=$(curl -s -X POST 'https://api.notion.com/v1/search' \
  -H "Authorization: Bearer $API_KEY" \
  -H "Content-Type: application/json" \
  -H "Notion-Version: $NOTION_VERSION" \
  -d '{"query": "Software AI Engineering Training", "filter": {"property": "object", "value": "page"}}')

# Extract the page ID (you may need to adjust this based on search results)
echo "Search results:"
echo "$SEARCH_RESULT" | python3 -c "
import sys, json
data = json.load(sys.stdin)
if 'results' in data and len(data['results']) > 0:
    for r in data['results']:
        title = ''
        if 'properties' in r and 'title' in r['properties']:
            title_arr = r['properties']['title'].get('title', [])
            if title_arr:
                title = title_arr[0].get('text', {}).get('content', '')
        elif 'properties' in r and 'Name' in r['properties']:
            title_arr = r['properties']['Name'].get('title', [])
            if title_arr:
                title = title_arr[0].get('text', {}).get('content', '')
        print(f\"ID: {r['id']} - Title: {title}\")
else:
    print('No results found')
    print(json.dumps(data, indent=2))
"

echo ""
echo "Please enter the parent page ID (Software AI Engineering Training):"
read PARENT_PAGE_ID

if [ -z "$PARENT_PAGE_ID" ]; then
  echo "No parent page ID provided. Exiting."
  exit 1
fi

echo ""
echo "📝 Creating KATAS page under parent: $PARENT_PAGE_ID"

# Create the KATAS page with comprehensive content
RESPONSE=$(curl -s -X POST 'https://api.notion.com/v1/pages' \
  -H "Authorization: Bearer $API_KEY" \
  -H "Content-Type: application/json" \
  -H "Notion-Version: $NOTION_VERSION" \
  -d '{
    "parent": { "page_id": "'"$PARENT_PAGE_ID"'" },
    "properties": {
      "title": [
        {
          "text": { "content": "KATAS" }
        }
      ]
    },
    "children": [
      {
        "object": "block",
        "type": "heading_1",
        "heading_1": {
          "rich_text": [{ "type": "text", "text": { "content": "Katas Repository" } }]
        }
      },
      {
        "object": "block",
        "type": "paragraph",
        "paragraph": {
          "rich_text": [{ "type": "text", "text": { "content": "A TypeScript repository containing coding katas and algorithmic exercises for practicing TDD and problem-solving skills." } }]
        }
      },
      {
        "object": "block",
        "type": "heading_2",
        "heading_2": {
          "rich_text": [{ "type": "text", "text": { "content": "📚 Tech Stack" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "Language: TypeScript" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "Testing: Jest" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "Linting: ESLint (Airbnb config)" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "Pre-commit hooks: Husky" } }]
        }
      },
      {
        "object": "block",
        "type": "heading_2",
        "heading_2": {
          "rich_text": [{ "type": "text", "text": { "content": "🏃 Running Tests" } }]
        }
      },
      {
        "object": "block",
        "type": "code",
        "code": {
          "rich_text": [{ "type": "text", "text": { "content": "yarn test        # Run all tests\nyarn test:watch  # Watch mode\nyarn test:full   # Lint + test with coverage" } }],
          "language": "bash"
        }
      },
      {
        "object": "block",
        "type": "heading_2",
        "heading_2": {
          "rich_text": [{ "type": "text", "text": { "content": "📁 Kata Modules (25 total)" } }]
        }
      },
      {
        "object": "block",
        "type": "heading_3",
        "heading_3": {
          "rich_text": [{ "type": "text", "text": { "content": "Classic Katas" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "fizzBuzz - Classic TDD kata: multiples of 3 return \"Fizz\", multiples of 5 return \"Buzz\"" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "bank - Bank Account kata: deposit, withdraw, print statement with running balance" } }]
        }
      },
      {
        "object": "block",
        "type": "heading_3",
        "heading_3": {
          "rich_text": [{ "type": "text", "text": { "content": "Utility Modules" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "binary-conversion - Convert integers and decimals to binary representation" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "twos-complement - Two'\''s complement binary operations" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "cubes - Generate cube values for numbers" } }]
        }
      },
      {
        "object": "block",
        "type": "heading_3",
        "heading_3": {
          "rich_text": [{ "type": "text", "text": { "content": "Project Euler Problems" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "e018 - Maximum Path Sum I: Find max path through triangle" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "e019 - Counting Sundays: Count Sundays on 1st of month (1901-2000)" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "e020 - Factorial Digit Sum: Sum of digits in 100!" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "e021 - Amicable Numbers: Find sum of amicable numbers under 10000" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "e022 - Names Scores: Calculate name scores from sorted list" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "e023 - Non-abundant Sums: Sum of integers not expressible as sum of two abundant numbers" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "e024 - Lexicographic Permutations: Find millionth lexicographic permutation" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "e025 - 1000-digit Fibonacci: Index of first Fibonacci with 1000 digits" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "e026 - Reciprocal Cycles: Find longest recurring cycle in unit fractions" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "e027 - Quadratic Primes: Find coefficients producing maximum consecutive primes" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "e028 - Number Spiral Diagonals: Sum of diagonals in 1001×1001 spiral" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "e029 - Distinct Powers: Count distinct terms in a^b sequence" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "e030 - Digit Fifth Powers: Sum of numbers equal to sum of 5th powers of digits" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "e031 - Coin Sums: Ways to make £2 using UK coins" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "e032 - Pandigital Products: Find 1-9 pandigital multiplicand/multiplier/product" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "e033 - Digit Cancelling Fractions: Find fractions with curious cancelling property" } }]
        }
      },
      {
        "object": "block",
        "type": "heading_3",
        "heading_3": {
          "rich_text": [{ "type": "text", "text": { "content": "Competitive Programming" } }]
        }
      },
      {
        "object": "block",
        "type": "bulleted_list_item",
        "bulleted_list_item": {
          "rich_text": [{ "type": "text", "text": { "content": "codeforces-1295A - Display Number: Maximize integer displayed with n segments" } }]
        }
      },
      {
        "object": "block",
        "type": "heading_2",
        "heading_2": {
          "rich_text": [{ "type": "text", "text": { "content": "📂 Project Structure" } }]
        }
      },
      {
        "object": "block",
        "type": "code",
        "code": {
          "rich_text": [{ "type": "text", "text": { "content": "katas/\n├── modules/           # All kata implementations\n│   ├── fizzBuzz/\n│   │   ├── src/       # Implementation\n│   │   └── test/      # Jest tests\n│   ├── bank/\n│   ├── e018-.../      # Project Euler problems\n│   └── ...\n├── package.json       # Dependencies & scripts\n├── tsconfig.json      # TypeScript config\n├── jest.config.js     # Jest configuration\n└── .eslintrc.js       # Linting rules" } }],
          "language": "plain text"
        }
      },
      {
        "object": "block",
        "type": "heading_2",
        "heading_2": {
          "rich_text": [{ "type": "text", "text": { "content": "🔗 Repository" } }]
        }
      },
      {
        "object": "block",
        "type": "paragraph",
        "paragraph": {
          "rich_text": [{ "type": "text", "text": { "content": "GitHub: TomSpencerLondon/katas" } }]
        }
      }
    ]
  }')

echo ""
echo "Response:"
echo "$RESPONSE" | python3 -c "
import sys, json
try:
    data = json.load(sys.stdin)
    if 'id' in data:
        print(f\"✅ Page created successfully!\")
        print(f\"Page ID: {data['id']}\")
        print(f\"URL: {data.get('url', 'N/A')}\")
    else:
        print('❌ Error creating page:')
        print(json.dumps(data, indent=2))
except Exception as e:
    print(f'Error parsing response: {e}')
"
