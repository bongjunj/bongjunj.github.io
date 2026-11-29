(require 'package)
(package-initialize)

(unless (require 'htmlize nil t)
  (error "htmlize >= 1.34 is required to export source blocks"))

(require 'ox-publish)

(setq org-html-validation-link nil)
(setq org-export-time-stamp-file nil)
(defun org-export-new-reference (references)
  (let ((new (1+ (length references))))
    (while (rassq new references)
      (setq new (1+ new)))
    new))


(setq org-html-head-extra
      (concat
       "<link rel=\"preconnect\" href=\"https://fonts.googleapis.com\">"
       "<link rel=\"preconnect\" href=\"https://fonts.gstatic.com\" crossorigin>"
       "<meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">"
       "<link href=\"https://fonts.googleapis.com/css2?family=Atkinson+Hyperlegible:ital,wght@0,400;0,700;1,400;1,700&family=IBM+Plex+Mono:ital,wght@0,400;0,500;0,600;0,700;1,400;1,700&family=IBM+Plex+Sans+KR:wght@400;500;600;700&display=swap\" rel=\"stylesheet\">"
       "<link rel=\"stylesheet\" href=\"/css/style.css\" type=\"text/css\"/>"))

(setq org-publish-project-alist
      '(("posts"
         :base-directory "./org/posts"
         :base-extension "org"
         :publishing-directory "./docs/posts"
         :recursive t
         :publishing-function org-html-publish-to-html
         :html-preamble-format (("en" "<header class=\"site-header\"><a href=\"/\">Bongjun Jang</a></header>"))

         :with-toc nil
         :with-author nil
         :with-timestamps nil
         :with-creator nil
         :section-numbers nil

         :auto-sitemap t
         :sitemap-filename "index.org"
         :sitemap-title "Blog"
         :sitemap-style list
         :sitemap-sort-files anti-chronologically)

        ("blog"
         :recursive t
         :base-directory "./org"
         :base-extension "org"
         :publishing-directory "./docs"
         :publishing-function org-html-publish-to-html
         ;; :html-postamble nil
         :section-numbers nil
         :exclude "posts/"

         :with-toc nil
         :with-author nil
         :with-timestamps nil
         :with-creator nil)

        ("static"
         :base-directory "./org"
         :base-extension "css\\|js\\|png\\|jpg\\|jpeg\\|gif\\|svg\\|webp"
         :publishing-directory "./docs"
         :recursive t
         :publishing-function org-publish-attachment)

        ("site"
         :components ("posts" "blog" "static"))))

(let ((org-publish-timestamp-directory
       (file-name-as-directory (make-temp-file "org-timestamps-" t))))
  (unwind-protect
      (org-publish-project "site" t)
    (delete-directory org-publish-timestamp-directory t)))
(message "build complete!")
