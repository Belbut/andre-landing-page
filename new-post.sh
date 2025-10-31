#!/bin/bash

# Script to create a new blog post with proper front matter
# Usage: ./new-post.sh "Your Post Title"

if [ -z "$1" ]; then
    echo "Usage: ./new-post.sh \"Your Post Title\""
    echo "Example: ./new-post.sh \"My First Blog Post\""
    exit 1
fi

# Get the title from the first argument
TITLE="$1"

# Generate slug from title (lowercase, replace spaces with hyphens)
SLUG=$(echo "$TITLE" | tr '[:upper:]' '[:lower:]' | sed 's/ /-/g' | sed 's/[^a-z0-9-]//g')

# Get today's date in YYYY-MM-DD format
DATE=$(date +%Y-%m-%d)

# Create filename
FILENAME="docs/blog/posts/${DATE}-${SLUG}.md"

# Check if file already exists
if [ -f "$FILENAME" ]; then
    echo "Error: File $FILENAME already exists!"
    exit 1
fi

# Create the blog post with front matter
cat > "$FILENAME" << EOF
---
title: $TITLE
date:
  created: $DATE
categories:
  - General
excerpt: A brief description of your post goes here.
---

<!-- more -->

# $TITLE

Write your blog post content here...

## Section 1

Your content...

## Section 2

More content...
EOF

echo "✓ Created new blog post: $FILENAME"
echo ""
echo "Next steps:"
echo "1. Edit the file to add your content"
echo "2. Update the excerpt in the front matter"
echo "3. Update categories as needed"
echo "4. Preview with: mkdocs serve"
echo ""
echo "Opening file location..."
echo "$FILENAME"
