set -o errexit


# install dependecies
pip install -r requirements.txt

# command to collect static files and pass to a folder static files
python manage.py collectstatic --no-input

# Make migrations and migrate
python manage.py makemigrations
python manage.py migrate
