# GitHub Copilot Instructions for MIS-UI Repository

## Repository Overview

The MIS-UI (Management Information System UI) is a React-based web application for Uganda Christian University. It provides comprehensive university management features including staff, student, and administrative interfaces.

## Critical Development Requirements

### Node.js and Environment Setup

**MANDATORY:** Use Node.js 18+ (current: v20.19.4 recommended)
- Memory allocation: Minimum 4GB available system memory for builds
- Environment variables: Set `NODE_OPTIONS="--max-old-space-size=9168"` for production builds

### Package Management

**ALWAYS** use the `--legacy-peer-deps` flag for all npm operations:
```bash
npm install --legacy-peer-deps
npm install <package> --save --legacy-peer-deps
```

The application has complex peer dependency requirements that require this flag.

## Validated Build and Development Commands

### Dependency Installation
**Command:** `npm install --legacy-peer-deps`
**Timeout:** 6 minutes
**Usage:** First-time setup or after package.json changes

### Development Server
**Command:** `npm start`
**Timeout:** 5 minutes for initial compilation
**Serves on:** `http://localhost:3000/staff`
**Notes:** 
- Compilation takes ~5 minutes on first run
- Subsequent changes compile much faster
- NEVER CANCEL during initial compilation

### Production Build
**Command:** `npm run build`
**Timeout:** 5 minutes (set timeout to 8 minutes for safety)
**Output:** `build/` directory
**Expected warnings:** CSS ordering warnings are normal and do not indicate failure
**Memory:** Requires 4GB+ available memory

### Testing
**Command:** `npm test`
**Status:** Testing infrastructure requires missing dependencies
**Note:** May not work out-of-the-box without additional setup

## Key Technology Stack

### Frontend Framework
- **React 18.3.1** with functional components and hooks
- **Material-UI v4.12.3** for UI components (note: legacy version)
- **React Router 5.3.0** for navigation

### State Management
- **TanStack React Query 5.85.0** for server state
- React Context for local state
- Custom hooks for business logic

### Build System
- **Create React App 5.0.1** with custom webpack configuration
- **customize-cra** for build customization
- Memory-intensive builds requiring optimization flags

### Key Dependencies to Know
- DevExpress components for data grids and charts
- Material-UI components and theming
- FilePond for file uploads
- React Beautiful DnD for drag-and-drop
- ApexCharts and ChartJS for data visualization
- PDF handling with react-pdf-viewer

## Directory Structure

```
src/
├── components/        # Reusable UI components
├── views/            # Page-level components
├── layouts/          # Layout wrappers
├── contexts/         # React Context providers
├── hooks/            # Custom React hooks
├── routes/           # Routing configuration
├── assets/           # Static assets
├── theme/            # Material-UI theme configuration
├── util/             # Utility functions
└── constants/        # Application constants

public/               # Static public files
build/               # Production build output (generated)
```

## Critical Development Guidelines

### Code Style and Patterns

### API Endpoints and Hooks
- Define API endpoints as constants in the same file as the related hooks/components. For shared endpoints, group them logically.
- Specify property types (PropTypes or TypeScript types) for all custom hooks.
- Place all hooks related to results or similar endpoints in a dedicated folder (e.g., `src/hooks/results/`). For other endpoint groups, use a similar folder structure under `src/hooks/`.
- Create a query key factory for endpoints that share the same base path to avoid repetition in React Query usage.
- Add JS documentation to every hook, including usage examples where possible.

### Performance Considerations
- Lazy load routes and heavy components
- Optimize Material-UI imports
- Use React.memo for expensive renders
- Implement proper dependency arrays in useEffect

### Build Optimization
- Monitor memory usage during builds
- Use production environment variables
- Enable source maps for debugging (controlled by GENERATE_SOURCEMAP)

## Known Issues and Troubleshooting

### Build Failures
- **Memory issues:** Increase Node.js heap size or system memory
- **Peer dependency conflicts:** Always use --legacy-peer-deps flag
- **CSS ordering warnings:** Normal behavior, not errors

### Development Server Issues
- **Slow initial compilation:** Expected, wait for full completion
- **Hot reload issues:** Restart development server
- **Memory leaks:** Monitor system memory during long development sessions

### Missing Testing Infrastructure
- Jest configuration may need updates
- Enzyme or React Testing Library setup required
- Test utilities and setup files missing

## Docker Development

The repository includes a [Dockerfile](../Dockerfile) for containerized development:

```dockerfile
# Build stage uses Node 20
FROM node:20-alpine AS build
# Installs with --legacy-peer-deps flag
# Production stage uses Nginx
```

**Docker build command:**
```bash
docker build -t mis-ui .
docker run -p 80:80 mis-ui
```

## Environment Configuration

### Required Environment Variables
- `NODE_ENV`: development/production
- `REACT_APP_*`: Any application-specific environment variables
- `PUBLIC_URL`: For deployment path configuration (currently /staff)

### Homepage Configuration
Current homepage is configured as: `"https://alpha.ucu.ac.ug/staff"`

## Manual Validation Procedures

### After Code Changes
1. Run `npm start` and verify development server starts
2. Navigate to `http://localhost:3000/staff`
3. Test critical user flows (login, navigation, data loading)
4. Run `npm run build` to ensure production build succeeds
5. Check browser console for errors

### Before Deployment
1. Verify all routes load correctly
2. Test responsive design on different screen sizes
3. Validate form submissions and data persistence
4. Check for console errors and warnings
5. Test browser compatibility (Chrome, Firefox, Safari, Edge)

## Common Development Tasks

### Adding New Dependencies
```bash
npm install <package-name> --save --legacy-peer-deps
```

### Creating New Components
- Place in `src/components/` for reusable components
- Place in `src/views/` for page-level components
- Use Material-UI components and theming
- Implement proper PropTypes or TypeScript definitions

### API Integration
- Use TanStack React Query for data fetching
- Implement proper loading and error states
- Follow existing patterns in the codebase

### Routing Updates
- Update `src/routes.js` for new routes
- Use React Router v5 patterns
- Implement route guards for authentication

## Security Considerations

- Never commit sensitive data or API keys
- Use environment variables for configuration
- Implement proper authentication and authorization
- Validate all user inputs
- Follow React security best practices

## Performance Monitoring

- Monitor bundle size with source-map-explorer
- Use React DevTools for performance profiling
- Implement error boundaries for graceful error handling
- Monitor memory usage during development and builds

## Deployment Notes

- Application is currently deployed at alpha.ucu.ac.ug/staff
- Build artifacts should be served from the `/staff` path
- Ensure proper server configuration for client-side routing
- Monitor build times and memory usage in CI environments

## NEVER CANCEL Operations

The following operations should NEVER be cancelled once started:
- `npm install --legacy-peer-deps` (6 minute timeout)
- `npm start` (5 minute initial compilation)
- `npm run build` (5 minute build process)

Cancelling these operations can leave the project in an inconsistent state requiring cleanup.

## Support and Resources

- Material-UI v4 documentation: https://v4.mui.com/
- React documentation: https://reactjs.org/docs/
- Create React App documentation: https://create-react-app.dev/docs/
- TanStack Query documentation: https://tanstack.com/query/latest

---

**Last Updated:** 2024-06-05
**Node.js Version:** 20.19.4
**npm Version:** 10.8.2
**React Version:** 18.3.1
**Material-UI Version:** 4.12.3