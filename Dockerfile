# Start from a core stack version
# manual https://jupyter-docker-stacks.readthedocs.io/en/latest/
ARG BASE_CONTAINER=quay.io/jupyter/all-spark-notebook:2025-10-13
FROM $BASE_CONTAINER

LABEL maintainer="Dmitry Dementiev <me@demenev.space>"

USER root

# WORKDIR /usr/local/bin/start-notebook.d
COPY ssh-agent.sh /usr/local/bin/start-notebook.d/
RUN chmod +x /usr/local/bin/start-notebook.d/ssh-agent.sh

RUN apt-get update && \
    apt-get install -y --no-install-recommends openssh-client mc ncdu htop maven tig language-pack-ru && \
    rm -rf /var/lib/apt/lists/*

USER $NB_UID

# Install Python 3 packages
# RUN mamba install -c conda-forge --quiet --yes \
#     jupyterlab-git \
#     python-snappy \
#     jupyterlab_widgets \
#     mamba_gator \
#     && \
#     conda clean --all -f -y 

# Install Python 3 packages
# RUN mamba install -c conda-forge --quiet --yes \
#     catboost \
#     xgboost \
#     lightgbm \
#     && \
#     conda clean --all -f -y 

# Install Python 3 packages
# RUN mamba install -c conda-forge --quiet --yes \
#     psycopg2 \
#     plotly \
#     hyperopt \
#     shap \
#     graphviz \
#     kaggle \
#     lxml \
#     html5lib \
#     && \
#     mamba clean --all -f -y 
	
#RUN mamba update -y --all



# Import matplotlib the first time to build the font cache.
ENV XDG_CACHE_HOME="/home/${NB_USER}/.cache/"




WORKDIR $HOME

EXPOSE 8888 4040 4041
