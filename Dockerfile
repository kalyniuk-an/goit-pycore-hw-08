FROM python:3.9.13-slim

WORKDIR /app

COPY task.py .

CMD ["python", "task.py"]

# 1. Використовуємо офіційний легкий базовий образ Python 3.9.13
# FROM python:3.9.13

# # 2. Встановлюємо змінне середовище, щоб Python не буферизував вивід (для миттєвого відображення в CLI)
# ENV PYTHONUNBUFFERED=1 \
#     POETRY_VERSION=1.8.2 \
#     POETRY_HOME="/opt/poetry" \
#     POETRY_VIRTUALENVS_CREATE=false

# # Додаємо Poetry до системного PATH
# ENV PATH="$POETRY_HOME/bin:$PATH"

# # 3. Встановлюємо системні залежності та Poetry
# RUN apt-get update && apt-get install -y --no-install-recommends curl \
#     && curl -sSL https://install.python-poetry.org | python3 - \
#     && apt-get purge -y --auto-remove curl \
#     && rm -rf /var/lib/apt/lists/*

# # 4. Встановлюємо робочу директорію всередині контейнера
# WORKDIR /app

# # 5. Спочатку копіюємо лише конфігураційні файли Poetry (для ефективного кешування шарів Docker)
# COPY pyproject.toml poetry.lock* /app/

# # 6. Встановлюємо залежності проекту без створення окремого venv всередині контейнера
# RUN poetry install --no-root --without dev

# # 7. Копіюємо решту файлів проекту (код програми)
# COPY . /app/

# # 8. Точка входу: за замовчуванням запускаємо персональний помічник
# CMD ["python", "task.py"]