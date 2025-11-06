# syntax=docker/dockerfile:1

FROM quay.io/projectquay/golang:1.25 AS builder

ARG TARGETPLATFORM
ARG BUILDPLATFORM
