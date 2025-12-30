# ---- Base image ----
FROM python:3.12-slim

# ---- Build-time argument ----
ARG PROJECT_NAME=skeleton_test

# ---- Environment settings ----
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

# ---- Runtime environment variables ----
ENV PROJECT_NAME=${PROJECT_NAME} \
    APP_ROOT=/opt/${PROJECT_NAME} \
    SRC_DIR=/opt/${PROJECT_NAME}/src \
    DATA_DIR=/opt/${PROJECT_NAME}/data \
    MODELS_DIR=/opt/${PROJECT_NAME}/models

# ---- System dependencies ----
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    git \
    libgl1 \
    && rm -rf /var/lib/apt/lists/*

# ---- Create directory structure ----
RUN mkdir -p \
    ${SRC_DIR} \
    ${DATA_DIR} \
    ${MODELS_DIR}

# ---- Set working directory ----
WORKDIR ${SRC_DIR}

#COPY requirements.txt /tmp/requirements.txt
# ---- Copy source code ----
COPY . ${SRC_DIR}

CMD ["python"]
