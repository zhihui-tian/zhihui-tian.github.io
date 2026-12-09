# zhihui-tian.github.io

Personal academic homepage of Zhihui Tian, built from the
[AcadHomepage](https://github.com/RayeRen/acad-homepage.github.io) Jekyll template.

- Content: `_pages/about.md` (home page: about, news, publications, demo, talks, experience, education)
- Sidebar and site settings: `_config.yml`; top navigation: `_data/navigation.yml`
- Images: `images/`; CV PDF and the demo video: `files/`
- Blog: standalone HTML pages under `blog/`, listed by hand on the Blog page, `_pages/blog.md` (served at `/blog/`).
  `./sync_blog.sh` copies the diffusion course pages from `~/Documents/diffusion-course` into `blog/diffusion-course/`
- Deployment: `.github/workflows/deploy.yml` builds the site and publishes it to the `gh-pages` branch

The previous al-folio version of the site is kept on the `al-folio-version` branch.
