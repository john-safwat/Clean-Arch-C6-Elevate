#!/usr/bin/env bash

# ==============================================================================
# Flutter Unit Test Runner Script
# Runs: flutter pub get -> build_runner -> flutter test
# ==============================================================================

set -eo pipefail

# Text styling and colors
BOLD='\033[1m'
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

log_info() {
    echo -e "${BLUE}${BOLD}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}${BOLD}[SUCCESS]${NC} $1"
}

log_warn() {
    echo -e "${YELLOW}${BOLD}[WARN]${NC} $1"
}

log_error() {
    echo -e "${RED}${BOLD}[ERROR]${NC} $1"
}

# Error trap handler
cleanup_on_error() {
    local exit_code=$?
    if [ $exit_code -ne 0 ]; then
        log_error "Test pipeline failed with exit code: $exit_code"
    fi
    exit $exit_code
}
trap cleanup_on_error EXIT

# Options default values
RUN_COVERAGE=false
RUN_CLEAN=false
SKIP_BUILD_RUNNER=false

# Usage / Help menu
usage() {
    cat <<EOF
Usage: $(basename "$0") [OPTIONS]

Options:
  -c, --coverage          Generate code coverage report (lcov.info)
  -C, --clean             Run 'flutter clean' before resolving dependencies
  -s, --skip-build-runner Skip the 'build_runner' code generation step
  -h, --help              Show this help message and exit
EOF
    exit 0
}

# Parse command line flags
while [[ $# -gt 0 ]]; do
    case "$1" in
        -c|--coverage)
            RUN_COVERAGE=true
            shift
            ;;
        -C|--clean)
            RUN_CLEAN=true
            shift
            ;;
        -s|--skip-build-runner)
            SKIP_BUILD_RUNNER=true
            shift
            ;;
        -h|--help)
            usage
            ;;
        *)
            log_warn "Unknown argument: $1"
            usage
            ;;
    esac
done

echo -e "${BOLD}=========================================${NC}"
echo -e "${BOLD}      Flutter Test Pipeline Runner      ${NC}"
echo -e "${BOLD}=========================================${NC}\n"

# Verify Flutter CLI is installed
if ! command -v flutter &> /dev/null; then
    log_error "Flutter is not installed or not in PATH."
    exit 1
fi

# Verify pubspec.yaml exists in the current directory
if [ ! -f "pubspec.yaml" ]; then
    log_error "No pubspec.yaml found in $(pwd). Please run this script from the root of a Flutter project."
    exit 1
fi

# Optional Step: Flutter Clean
if [ "$RUN_CLEAN" = true ]; then
    log_info "1. Cleaning Flutter project..."
    flutter clean
    log_success "Clean completed.\n"
fi

# Step 1: Flutter Pub Get
log_info "1. Fetching dependencies (flutter pub get)..."
flutter pub get
log_success "Dependencies resolved.\n"

# Step 2: Build Runner
if [ "$SKIP_BUILD_RUNNER" = true ]; then
    log_warn "2. Skipping build_runner as requested.\n"
else
    # Check if build_runner is present in pubspec.yaml
    if grep -q "build_runner:" pubspec.yaml; then
        log_info "2. Running build_runner (dart run build_runner build --delete-conflicting-outputs)..."
        dart run build_runner build --delete-conflicting-outputs
        log_success "Code generation completed.\n"
    else
        log_warn "2. 'build_runner' not found in pubspec.yaml. Skipping code generation.\n"
    fi
fi

# Step 3: Flutter Test
log_info "3. Running unit tests (flutter test)..."

TEST_ARGS=()
if [ "$RUN_COVERAGE" = true ]; then
    TEST_ARGS+=("--coverage")
    log_info "Coverage reporting enabled (results will be in coverage/lcov.info)"
fi

flutter test "${TEST_ARGS[@]}"

log_success "All unit tests passed successfully!"
echo -e "\n${GREEN}${BOLD}=========================================${NC}"
echo -e "${GREEN}${BOLD}            PIPELINE PASSED             ${NC}"
echo -e "${GREEN}${BOLD}=========================================${NC}"