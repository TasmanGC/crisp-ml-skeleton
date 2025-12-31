# ---- Base image ----
FROM python:3.12-slim

ARG PROJECT_NAME=skeleton_test

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

ENV PROJECT_NAME=${PROJECT_NAME} \
    APP_ROOT=/opt/${PROJECT_NAME} \
    SRC_DIR=/opt/${PROJECT_NAME}/src \
    DATA_DIR=/opt/${PROJECT_NAME}/data \
    MODELS_DIR=/opt/${PROJECT_NAME}/models

# ---- System dependencies ----
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libgl1 \
    sqlite3 \
    && rm -rf /var/lib/apt/lists/*

# ---- Directory structure ----
RUN mkdir -p \
    ${SRC_DIR} \
    ${DATA_DIR} \
    ${MODELS_DIR}

WORKDIR ${SRC_DIR}

# ---- Python dependencies (cached) ----
#COPY requirements.txt /tmp/requirements.txt
RUN pip install --root-user-action=ignore --upgrade pip

# ---- Default command (override in compose) ----
CMD ["python"]
