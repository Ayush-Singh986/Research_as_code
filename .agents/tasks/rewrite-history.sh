#!/bin/bash

export GIT_AUTHOR_NAME="Ayush-Singh986"
export GIT_AUTHOR_EMAIL="ayush2003sing@gmail.com"
export GIT_COMMITTER_NAME="Ayush-Singh986"
export GIT_COMMITTER_EMAIL="ayush2003sing@gmail.com"

export FILTER_BRANCH_SQUELCH_WARNING=1

git filter-branch -f --env-filter '
GIT_AUTHOR_NAME="Ayush-Singh986"
GIT_AUTHOR_EMAIL="ayush2003sing@gmail.com"
GIT_COMMITTER_NAME="Ayush-Singh986"
GIT_COMMITTER_EMAIL="ayush2003sing@gmail.com"
' --tag-name-filter cat -- --all
