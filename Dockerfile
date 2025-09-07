# Dockerfile para Machine Learning com suporte GPU NVIDIA
# Baseado na imagem NVIDIA CUDA 12.8 com Ubuntu 22.04

FROM nvidia/cuda:12.8.0-devel-ubuntu22.04

# Definir variáveis de ambiente
ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHON_VERSION=3.11
ENV VIRTUAL_ENV=/opt/venv
ENV PATH="$VIRTUAL_ENV/bin:$PATH"

# Metadados
LABEL maintainer="ML GPU Container"
LABEL description="Container para Machine Learning com suporte GPU NVIDIA"
LABEL cuda_version="12.8.0"
LABEL python_version="3.11"

# Atualizar sistema e instalar dependências básicas
RUN apt-get update && apt-get install -y \
    python3.11 \
    python3.11-dev \
    python3.11-venv \
    python3-pip \
    build-essential \
    cmake \
    git \
    wget \
    curl \
    vim \
    nano \
    htop \
    tree \
    unzip \
    software-properties-common \
    pkg-config \
    libjpeg-dev \
    libpng-dev \
    libtiff-dev \
    libavcodec-dev \
    libavformat-dev \
    libswscale-dev \
    libv4l-dev \
    libxvidcore-dev \
    libx264-dev \
    libgtk-3-dev \
    libatlas-base-dev \
    gfortran \
    libhdf5-dev \
    libssl-dev \
    libffi-dev \
    && rm -rf /var/lib/apt/lists/*

# Criar ambiente virtual Python
RUN python3.11 -m venv $VIRTUAL_ENV

# Atualizar pip, setuptools e wheel no ambiente virtual
RUN pip install --upgrade pip setuptools wheel

# Instalar PyTorch com suporte CUDA 12.1 (compatível com CUDA 12.8)
RUN pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu121

# Instalar pacotes essenciais de Machine Learning
RUN pip install \
    numpy==1.26.4 \
    pandas==2.2.2 \
    scikit-learn==1.5.1 \
    matplotlib==3.8.4 \
    seaborn==0.13.2 \
    plotly==5.20.0 \
    jupyterlab==4.2.5 \
    notebook==7.2.1 \
    ipywidgets==8.1.3

# Instalar TensorFlow com suporte GPU
RUN pip install tensorflow[and-cuda]==2.16.2

# Instalar bibliotecas específicas de Deep Learning
RUN pip install \
    accelerate==0.33.0 \
    diffusers==0.30.0 \
    xformers==0.0.27

# Instalar bibliotecas de visão computacional
RUN pip install \
    opencv-python==4.10.0.84 \
    Pillow==10.4.0 \
    imageio==2.35.1 \
    scikit-image==0.24.0 \
    albumentations==1.4.15

# Instalar bibliotecas de processamento de dados e análise
RUN pip install \
    scipy==1.14.1 \
    statsmodels==0.14.2 \
    xgboost==2.1.1 \
    lightgbm==4.5.0 \
    catboost==1.2.5 \
    optuna==3.6.1 \
    naive-bayes==0.1.1

# Instalar ferramentas de monitoramento e logging
RUN pip install \
    wandb==0.17.7 \
    tensorboard==2.16.2 \
    mlflow==2.22.1 \
    psycopg2-binary \
    tqdm==4.66.5

# Instalar ferramentas de NLP
RUN pip install \
    transformers==4.44.0 \
    datasets==2.20.0 \
    tokenizers==0.19.1 \
    spacy==3.7.5 \
    nltk==3.8.1 \
    gensim==4.3.3 \
    sentence-transformers==3.0.1

# Instalar bibliotecas úteis adicionais
RUN pip install \
    requests==2.32.3 \
    aiohttp==3.10.5 \
    fastapi==0.112.2 \
    uvicorn==0.30.6 \
    streamlit==1.37.1 \
    gradio==4.44.0

# Instalar pacotes curso
RUN pip install \
    openai==1.106.0 \
    langchain==0.3.27 \
    langchain-community \
    langchain-core \
    langchain-openai \
    faiss-cpu==1.12.0 \
    pypdf==6.0.0 \
    yellowbrick==1.5 \
    mlxtend==0.23.0 \
    h2o==3.46.0.7 \
    imblearn \
    numba==0.61.2 \
    opencv-contrib-python==4.12.0.88 \
    lime==0.2.0.1 \
    interpret==0.7.2 \
    eli5==0.16.0 \
    shap==0.48.0 \
    google.generativeai==0.8.5 \
    hf_xet==1.1.3 \
    openai-whisper==20250625 \
    duckduckgo-search==8.1.1 \
    pmdarima==2.0.4 \
    pygad==3.5.0 \
    scikit-fuzzy==0.5.0 


# Criar diretórios de trabalho
RUN mkdir -p /workspace /data /models /notebooks /scripts

# Definir diretório de trabalho
WORKDIR /workspace

# Configurar Jupyter Lab
RUN jupyter lab --generate-config && \
    echo "c.ServerApp.ip = '0.0.0.0'" >> ~/.jupyter/jupyter_lab_config.py && \
    echo "c.ServerApp.port = 8888" >> ~/.jupyter/jupyter_lab_config.py && \
    echo "c.ServerApp.token = ''" >> ~/.jupyter/jupyter_lab_config.py && \
    echo "c.ServerApp.password = ''" >> ~/.jupyter/jupyter_lab_config.py && \
    echo "c.ServerApp.allow_root = True" >> ~/.jupyter/jupyter_lab_config.py

# Expor portas
EXPOSE 8888 5000 6006 8501 7860

# Verificar instalações
RUN python -c "import torch; print(f'PyTorch: {torch.__version__}'); print(f'CUDA disponível: {torch.cuda.is_available()}'); print(f'Número de GPUs: {torch.cuda.device_count()}')" && \
    python -c "import tensorflow as tf; print(f'TensorFlow: {tf.__version__}'); print(f'GPUs TensorFlow: {len(tf.config.list_physical_devices(\"GPU\"))}')"

# Script de entrada
CMD ["bash"]