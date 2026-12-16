#!/bin/sh
# The profile links only public repositories of this organization that
# exist, and the design library's site; it links nothing else and carries no
# email address.
set -eu
readme=profile/README.md
status=0
for repo in $(grep -o 'github\.com/creator-desk/[A-Za-z0-9._-]*' "$readme" | sed 's#.*/##' | sort -u); do
  private=$(gh api "repos/creator-desk/$repo" --jq .private 2>/dev/null || echo missing)
  if [ "$private" != "false" ]; then
    echo "profile links creator-desk/$repo, which is $( [ "$private" = true ] && echo private || echo missing )"
    status=1
  fi
done
for url in $(grep -oE '(https?://|www\.)[^]) >"<]+' "$readme" | sort -u); do
  case "$url" in
    https://github.com/creator-desk/*)
      path=${url#https://github.com/creator-desk/}
      case "${path%%#*}" in
        "" | */*)
          echo "profile links $url, which is not a repository of this organization"
          status=1
          ;;
      esac
      ;;
    https://briochepixels.com/) ;;
    *)
      echo "profile links $url, which is not a repository of this organization"
      status=1
      ;;
  esac
done
if grep -nE '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' "$readme"; then
  echo "profile carries an email address"
  status=1
fi
exit $status
