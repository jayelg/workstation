FROM rootfs AS kernel-split
RUN mkdir /kernel && \
    bootc container split-kernel-and-rootfs --rootfs / --output /kernel

FROM ${SPLIT_BASE} AS split

FROM split AS sealed-uki
ARG COMPOSEFS_DIGEST
RUN --mount=type=bind,from=split,target=/target \
    --mount=type=bind,from=split,source=/kernel,target=/kernel \
    --mount=type=bind,from=ctx,source=@COMPONENT@/canary,target=/canary,ro \
    --mount=type=bind,from=ctx,source=@COMPONENT@/seal.sh,target=/ctx/seal.sh,ro \
    --mount=type=secret,id=mok_privkey,target=/run/secrets/mok_privkey,required=false \
    --mount=type=secret,id=pcr_privkey,target=/run/secrets/pcr_privkey,required=false \
    --mount=type=tmpfs,target=/var/tmp \
    --mount=type=tmpfs,target=/tmp \
    bash /ctx/seal.sh

FROM split
COPY --from=sealed-uki /out/*.efi /boot/EFI/Linux/
