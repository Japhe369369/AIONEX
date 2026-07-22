FROM minio/minio:latest

# Expose ports
EXPOSE 9000 9001

# Set entrypoint
ENTRYPOINT ["minio"]

# Default command
CMD ["server", "/data", "--console-address", ":9001"]
