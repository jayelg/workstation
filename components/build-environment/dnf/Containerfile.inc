# No systemd runs during the image build.
# dnf5 fails the install when a package script tries to start a service.
# With this variable, systemctl ignores such a call and still enables and disables units.
# ENV would keep the variable in the finished image.
ARG SYSTEMD_OFFLINE=1
