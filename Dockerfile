
FROM mcr.microsoft.com/dotnet/runtime:10.0

WORKDIR /server

# Copy the extracted SS14 server package
COPY . .

# Create persistent data directory
RUN mkdir -p /data \
    && chown -R 1654:1654 /server /data \
    && chmod +x /server/Robust.Server

# Run as non-root user
USER 1654:1654

# SS14 game networking port
EXPOSE 1212/udp

# HTTP status API (if enabled on this port)
EXPOSE 1212/tcp

# Launch the server
ENTRYPOINT ["./Robust.Server"]
CMD ["--data-dir", "/data"]
