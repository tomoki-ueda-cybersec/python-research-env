FROM mambaorg/micromamba:2.3.2

################################
# Environment Variables
################################

ENV PATH=/opt/conda/bin:$PATH \
    PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_NO_CACHE_DIR=1 \
    MPLBACKEND=Agg

################################
# Install Dependencies
################################

COPY --chown=$MAMBA_USER:$MAMBA_USER \
    environment.yml /tmp/environment.yml

RUN micromamba install \
        --name base \
        --file /tmp/environment.yml \
        --yes && \
    micromamba clean --all --yes && \
    rm -f /tmp/environment.yml

################################
# Activate Conda Environment
################################

ARG MAMBA_DOCKERFILE_ACTIVATE=1

RUN python --version

################################
# Working Directory
################################

WORKDIR /workspace

################################
# OCI Metadata
################################

LABEL org.opencontainers.image.title="Python Research Environment"

LABEL org.opencontainers.image.description="General-purpose Python research environment for molecular simulation, scientific computing, data analysis and document processing"