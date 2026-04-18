FROM fedora:43

RUN dnf install -y nodejs npm git && dnf clean all

RUN npm install -g @anthropic-ai/claude-code

RUN mkdir -p /root/.claude

WORKDIR /workspace

ENTRYPOINT ["claude"]
CMD []
