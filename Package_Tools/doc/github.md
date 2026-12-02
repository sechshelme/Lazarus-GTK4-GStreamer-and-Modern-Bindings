# Respo auf Kosole erstellen

Achtung, es hat keine Vorteil.

```sh
gh auth login 
```
GitHub.com -> [Enter]
HTTPS -> [Enter]
Login with a web browser  -> [Enter]
code xxxx-xxxx kopieren
Auf Webseite einlogen
```sh
gh repo create mein-neues-repo --private
```

# Release Updaten

Einfaches Release:
```sh
gh release create 10.26 --title "Lazarus-GNOME-10.26" --notes "release Lazarus-GNOME-10.26"
```

Mit Zip:
```sh
#!/bin/bash
VERSION="10.26"
git archive --format=zip HEAD -o "Lazarus-GNOME-${VERSION}-packages.zip"
zip -d "Lazarus-GNOME-${VERSION}-packages.zip" "**/C-include/"
gh release create "${VERSION}" "./Lazarus-GNOME-${VERSION}-packages.zip" --title "Lazarus-GNOME-${VERSION}" --notes "release Lazarus-GNOME-${VERSION}"


gh release create 10.26 --title "Lazarus-GNOME-10.26" --notes "release Lazarus-GNOME-10.26"
git archive --format=zip HEAD -o Lazarus-GNOME-10.26-packages.zip
```
 


# Issues auflisten

Achtung, die mir Curl geben nur die neusten Issues aus

## Github
```sh
gh search issues "author:sechshelme" -L 100
```
```sh
curl -s -H "User-Agent: Mozilla" "https://api.github.com/search/issues?q=author:sechshelme+type:issue" | jq -r '.items[] | "[\(.state)]\t#\(.number)\t\(.title)"'
```

## Gnome
```sh
curl -s "https://gitlab.gnome.org/api/v4/issues?author_username=sechshelme&scope=all" | jq -r '.[] | "[\(.state)]\t#\(.iid)\t\(.title)"'
```

## Freedeskop
```sh
curl -s "https://gitlab.freedesktop.org/api/v4/issues?author_username=sechshelme&scope=all" | jq -r '.[] | "[\(.state)]\t#\(.iid)\t\(.title)"'
```

## Lazarus
```sh
curl -s "https://gitlab.com/api/v4/issues?author_username=sechshelme&scope=all" | jq -r '.[] | "[\(.state)]\t#\(.iid)\t\(.title)"'
```



