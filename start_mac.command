#!/bin/bash
cd "$(dirname "$0")" || exit 1
if ! command -v python3 >/dev/null; then
  echo "Python не найден. Установите его с https://www.python.org/downloads/ и запустите файл снова."
  exit 1
fi
set -e
[ -x venv/bin/python ] || python3 -m venv venv
venv/bin/python -m pip install -q -r requirements.txt
venv/bin/python manage.py migrate
venv/bin/python manage.py demo
(sleep 3; command -v open >/dev/null && open http://127.0.0.1:8000/) &
venv/bin/python manage.py runserver
