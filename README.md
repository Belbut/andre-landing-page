# Andre's Blog

A personal blog and landing page built with MkDocs and Material theme, deployed to GitHub Pages.

**Live Site** (after deployment): `https://[your-username].github.io/andre-landing-page/`

---

## 🚀 Quick Start Guide

### Prerequisites

Make sure you have Python installed (Python 3.8 or higher):
```bash
python --version
```

### Step 1: Clone the Repository

```bash
git clone https://github.com/EnkrateiaLucca/andre-landing-page.git
cd andre-landing-page
```

### Step 2: Install Dependencies

```bash
pip install mkdocs mkdocs-material
```

### Step 3: Preview Locally

Start the development server:
```bash
mkdocs serve
```

Open your browser to `http://localhost:8000` to see your blog!

The server has live-reload, so any changes you make will automatically refresh in the browser.

---

## ✍️ Writing Blog Posts - THE EASY WAY

### Create a New Post with One Command

Simply run:
```bash
./new-post.sh "Your Post Title Here"
```

**Example:**
```bash
./new-post.sh "My First Adventure in Coding"
```

This will:
- ✅ Create a new post file with today's date
- ✅ Generate a URL-friendly filename
- ✅ Add all the required front matter
- ✅ Set up a blog post template for you to fill in

The file will be created at: `docs/blog/posts/YYYY-MM-DD-your-post-title.md`

### After Creating a Post

1. Open the newly created file in your favorite text editor
2. Update the `excerpt` in the front matter (this shows on the blog listing page)
3. Add or change `categories` as needed
4. Write your content below the `<!-- more -->` line
5. Preview with `mkdocs serve`

### Manual Post Creation (if needed)

If you prefer to create posts manually:

1. Create a file in `docs/blog/posts/` with this format:
   ```
   YYYY-MM-DD-your-post-title.md
   ```

2. Add this front matter at the top:
   ```yaml
   ---
   title: Your Post Title
   date:
     created: 2025-10-31
   categories:
     - Technology
     - Personal
   excerpt: A brief description that appears in the blog listing
   ---
   ```

3. Add the excerpt separator:
   ```markdown
   <!-- more -->
   ```

4. Write your content below

### Adding Images to Posts

1. Save images in `docs/blog/assets/`
2. Reference them in your posts:
   ```markdown
   ![Description of image](../assets/your-image.png)
   ```

---

## 🌐 Deploying to GitHub Pages

### First Time Deployment

**IMPORTANT**: Before deploying, update `mkdocs.yml`:
- Change `repo_url` to your actual GitHub repository URL
- Change `site_url` if you have a custom domain

Then run:
```bash
mkdocs gh-deploy
```

This single command will:
1. Build your site
2. Create a `gh-pages` branch
3. Push everything to GitHub
4. Make your site live!

### Enable GitHub Pages (One Time Setup)

After your first deployment:

1. Go to your repository on GitHub
2. Click **Settings** → **Pages**
3. Under **Source**, select `gh-pages` branch
4. Click **Save**

Your site will be live at `https://[your-username].github.io/andre-landing-page/` in a few minutes!

### Updating Your Published Site

Every time you want to publish new content:

1. Write your posts
2. Preview locally with `mkdocs serve`
3. When ready, run:
   ```bash
   mkdocs gh-deploy
   ```

That's it! Your changes are live.

---

## 📁 Project Structure

```
andre-landing-page/
├── docs/                              # All your content
│   ├── blog/                         # Blog system
│   │   ├── posts/                    # Your blog posts go here
│   │   │   └── 2025-10-31-welcome-to-my-blog.md
│   │   ├── assets/                   # Images and files
│   │   └── index.md                  # Blog landing page
│   ├── index.md                      # Homepage (your intro)
│   └── style.css                     # Custom styling
├── mkdocs.yml                        # Site configuration
├── new-post.sh                       # Blog post creation script
├── .gitignore                        # Git ignore rules
└── README.md                         # This file
```

---

## 🎨 Customization

### Update Your Personal Info

1. **Homepage** - Edit `docs/index.md`
2. **Blog Landing Page** - Edit `docs/blog/index.md`
3. **Site Name** - Change `site_name` in `mkdocs.yml`
4. **Repository URL** - Update `repo_url` in `mkdocs.yml`

### Styling

Edit `docs/style.css` to customize colors, fonts, and layout.

The theme is already configured with:
- Dark navigation
- Black primary color
- Dark mode toggle
- Responsive design
- Search functionality

---

## 🛠️ Common Commands

| Command | What it does |
|---------|-------------|
| `mkdocs serve` | Start local preview server |
| `mkdocs build` | Build the static site |
| `mkdocs gh-deploy` | Deploy to GitHub Pages |
| `./new-post.sh "Title"` | Create a new blog post |

---

## 💡 Tips

1. **Always preview before deploying** - Use `mkdocs serve` to check everything looks good
2. **Write descriptive excerpts** - They appear on the blog listing and help readers decide what to read
3. **Use categories** - Helps organize your content (Technology, Personal, Travel, etc.)
4. **Optimize images** - Keep them under 500KB for faster loading
5. **Write regularly** - Even short posts are valuable!

---

## 📚 Features

- ✅ Blog with pagination, categories, and archives
- ✅ One-command blog post creation
- ✅ Search functionality
- ✅ Responsive Material Design theme
- ✅ Dark mode support
- ✅ Syntax highlighting for code
- ✅ Rich markdown support
- ✅ GitHub Pages deployment

---

## ❓ Need Help?

- **MkDocs Documentation**: https://www.mkdocs.org/
- **Material Theme Guide**: https://squidfunk.github.io/mkdocs-material/
- **Markdown Guide**: https://www.markdownguide.org/

---

## 🎯 Quick Workflow Example

```bash
# 1. Create a new post
./new-post.sh "Why I Love Flying"

# 2. Edit the post in your favorite editor
# (The script tells you the exact file path)

# 3. Preview it locally
mkdocs serve

# 4. Deploy when ready
mkdocs gh-deploy
```

Done! Your post is live on the internet! 🎉

---

**Happy blogging, Andre!** ✈️
