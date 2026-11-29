(require 'ox-publish)

(setq org-publish-project-alist
      '(("embedded-site"
         :base-directory "./org"
         :base-extension "org"
         :publishing-directory "."
         :recursive nil
         :publishing-function org-html-publish-to-html

         ;; Org-Standard-CSS und JS komplett abschalten
         :html-head-include-default-style nil
         :html-head-include-scripts nil
         :html-doctype "html5"
         :html-html5-fancy t
         :html-head "<meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">
<link rel=\"stylesheet\" href=\"style.css\">"

         ;; Sauberer Export ohne unnötige Sektionsnummern/TOC
         :with-toc nil
         :section-numbers nil
         :with-author nil
         :with-creator nil
         :time-stamp-file nil

         ;; Navigation oben & Rechtliches unten
         :html-preamble "<header><nav>
<a href=\"index.html\">Beratung</a>
<a href=\"schulungen.html\">Schulungen</a>
<a href=\"impressum.html\">Impressum</a>
<a href=\"datenschutz.html\">Datenschutz</a>
</nav></header>"
         :html-postamble "<footer>
<p>&copy; 2026 [Dein Vor- und Nachname] &middot; <a href=\"impressum.html\">Impressum</a> &middot; <a href=\"datenschutz.html\">Datenschutz</a></p>
</footer>")))
