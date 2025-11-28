FROM odoo:18

USER root

RUN apt-get update && apt-get install -y --no-install-recommends \
    # python3-dev \
    # build-essential \
    # libffi-dev \
    # libssl-dev \
    # cargo \
    python3-debugpy \
    # python3-pydevd-odoo \
    zip 

# Ensure system packages are handled correctly if needed
ENV PIP_BREAK_SYSTEM_PACKAGES=1

# RUN pip3 install --upgrade pip
COPY ./requirements.txt /requirements.txt
RUN pip3 install --no-cache-dir -r /requirements.txt 
RUN rm /requirements.txt

# COPY ./misc.py /usr/lib/python3/dist-packages/odoo/tools/misc.py
