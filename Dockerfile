FROM python:3.10 AS app-dev
ENV PYTHONUNBUFFERED=1
RUN useradd -m -d /opt/spacedock -s /bin/bash spacedock
RUN pip3 install --upgrade pip setuptools wheel pip-licenses
WORKDIR /opt/spacedock
ADD requirements-backend.txt ./
RUN pip3 install -r requirements-backend.txt
ADD . ./
RUN pip3 install -v ./

FROM app-dev AS celery
ADD requirements-celery.txt ./
RUN pip3 install -r requirements-celery.txt

FROM app-dev AS app-prod
ADD requirements-prod.txt ./
RUN pip3 install -r requirements-prod.txt
