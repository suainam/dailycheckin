FROM python:3.9-alpine

ARG VCS_REF=unknown

LABEL org.opencontainers.image.source="https://github.com/suainam/dailycheckin" \
      org.opencontainers.image.revision="${VCS_REF}"

WORKDIR /dailycheckin

COPY docker/start.sh /usr/local/bin/start.sh
COPY docker/default_task.sh /dailycheckin/default_task.sh
COPY docker/config.template.json /dailycheckin/config.template.json
COPY docker/crontab_list.sh /dailycheckin/crontab_list.sh
COPY README.md requirements.txt setup.py pyproject.toml ./
COPY dailycheckin ./dailycheckin

RUN set -ex \
    && apk update \
    && apk upgrade \
    && apk add --no-cache gcc g++ make libffi-dev openssl-dev \
    && ln -sf /usr/share/zoneinfo/Asia/Shanghai /etc/localtime \
    && echo "Asia/Shanghai" > /etc/timezone \
    && chmod +x /usr/local/bin/start.sh /dailycheckin/default_task.sh \
    && pip install --no-cache-dir .

ENTRYPOINT ["start.sh"]
