# Exercise 3.4: image "builder". docker:git has both the Docker CLI and git.
# The host's Docker daemon is used through the mounted /var/run/docker.sock:
#   docker run -e DOCKER_USER=<user> -e DOCKER_PWD=<password> \
#     -v /var/run/docker.sock:/var/run/docker.sock builder <github-repo> <docker-image>
FROM docker:git

COPY builder.sh /usr/local/bin/builder.sh
RUN chmod +x /usr/local/bin/builder.sh

# ENTRYPOINT: the arguments given to "docker run ... builder" go straight to the script.
ENTRYPOINT ["/usr/local/bin/builder.sh"]
