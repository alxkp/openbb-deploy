FROM python:3.12-slim

RUN useradd -m -s /bin/bash appuser
WORKDIR /home/appuser/app

RUN mkdir -p /home/appuser/.openbb_platform && \
    chown -R appuser:appuser /home/appuser

USER appuser
ENV PATH="/home/appuser/.local/bin:${PATH}"

# Install openbb with all providers
RUN pip install --user "openbb[all]"

# Critical: build static assets after install
RUN openbb-build

EXPOSE 6900
CMD ["openbb-api", "--host", "0.0.0.0", "--port", "6900"]