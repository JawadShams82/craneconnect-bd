# 🤝 Contributing to CraneConnect BD

Thank you for your interest in contributing to **CraneConnect BD**! This guide will help you get started.

## Code of Conduct

- Be respectful and inclusive
- Provide constructive feedback
- Report issues professionally
- Credit and acknowledge contributions

## How to Contribute

### 1. Fork & Clone Repository

```bash
# Fork on GitHub (click "Fork" button)
# Clone your fork
git clone https://github.com/YOUR_USERNAME/craneconnect-bd.git
cd craneconnect-bd

# Add upstream reference
git remote add upstream https://github.com/ORIGINAL_OWNER/craneconnect-bd.git
```

### 2. Create Feature Branch

```bash
# Update main branch
git fetch upstream
git checkout develop
git merge upstream/develop

# Create feature branch
git checkout -b feature/your-feature-name

# Branch naming convention:
# feature/feature-name      - New feature
# bugfix/bug-description    - Bug fix
# docs/documentation-topic  - Documentation
# refactor/component-name   - Code refactoring
# test/test-description     - Tests
```

### 3. Make Changes & Commit

**Commit Message Format:**
```
<type>(<scope>): <subject>

<body>

<footer>
```

**Examples:**
```
feat(auth): implement OTP verification
fix(cranes): fix search filter bug
docs(api): update endpoint documentation
refactor(bookings): simplify state machine logic
test(cranes): add search filter tests
```

**Types:**
- `feat:` New feature
- `fix:` Bug fix
- `docs:` Documentation
- `refactor:` Code refactoring
- `test:` Tests
- `style:` Code style
- `chore:` Build, dependencies

**Commit Guidelines:**
- Keep commits atomic (one logical change per commit)
- Write clear commit messages
- Reference issue numbers: `Fixes #123`

### 4. Push & Create Pull Request

```bash
# Push to your fork
git push origin feature/your-feature-name

# Go to GitHub and create Pull Request
# - Write clear PR title and description
# - Link related issues
# - Add screenshots for UI changes
```

**PR Template:**
```markdown
## Description
Brief description of changes

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Documentation update

## Testing
- [ ] Tested on device/browser
- [ ] All tests pass
- [ ] No performance regression

## Screenshots (if applicable)
[Add screenshots]

## Related Issues
Fixes #123

## Checklist
- [ ] Code follows style guidelines
- [ ] Self-review completed
- [ ] Comments added for complex logic
- [ ] Documentation updated
- [ ] No breaking changes
```

## Development Guidelines

### Backend (Node.js + Express)

**File Structure:**
```
src/modules/feature/
├── feature.routes.js       # Route definitions
├── feature.controller.js   # Request handlers
├── feature.service.js      # Business logic
└── feature.validation.js   # Input validation
```

**Code Style:**
```javascript
// Use async/await, not callbacks
async function getUser(id) {
  const user = await db.query('SELECT * FROM users WHERE id = $1', [id]);
  return user.rows[0];
}

// Use error handling
try {
  // code
} catch (error) {
  logger.error('Error message', error);
  throw new AppError('User-friendly message', 400);
}
```

**Testing:**
- Write unit tests for services
- Write integration tests for API endpoints
- Aim for 70%+ coverage

### Mobile (Flutter)

**Directory Structure:**
```
lib/features/feature/
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
├── domain/
│   ├── entities/
│   └── usecases/
└── presentation/
    ├── widgets/
    ├── pages/
    └── provider/
```

**Code Style:**
```dart
// Use const constructors where possible
const MyWidget();

// Use named parameters
void navigate({
  required String route,
  InterfaceModel? params,
});

// Use freezed for model classes
@freezed
class User with _$User {
  const factory User({
    required String id,
    required String name,
  }) = _User;
}
```

**State Management:**
- Use Riverpod for state management
- Keep providers simple (single responsibility)
- Document complex provider logic

### Admin Dashboard (React)

**Component Structure:**
```jsx
// Functional component with hooks
export function UserTable({ users, onEdit }) {
  const [sortBy, setSortBy] = useState('name');
  
  useEffect(() => {
    // Side effects
  }, [users]);
  
  return (
    <div className="user-table">
      {/* JSX */}
    </div>
  );
}
```

**Styling:**
- Use TailwindCSS for all styling
- Avoid inline styles
- Follow design system colors

## Code Quality Standards

### Linting & Formatting

**Backend:**
```bash
npm run lint          # Check
npm run lint:fix      # Auto-fix
```

**Admin:**
```bash
npm run lint          # Check
npm run format        # Auto-format
```

**Mobile:**
```bash
flutter format lib/   # Format
flutter analyze       # Lint
```

### Performance

- Avoid unnecessary re-renders (React)
- Use proper pagination for lists
- Cache API responses
- Optimize images before upload

### Security

- Never commit `.env` files
- Don't log sensitive data
- Validate all inputs
- Use parameterized queries
- Follow OWASP guidelines

## Testing Requirements

### Backend
- Write unit tests for services
- Write integration tests for APIs
- Test error cases
- Mock external services

```bash
npm test -- --coverage
```

### Mobile
- Widget tests for components
- Integration tests for flows

```bash
flutter test --coverage
```

### Admin
- Component tests with React Testing Library
- E2E tests for critical flows

## Documentation

- Update README for major changes
- Add comments for complex logic
- Keep API documentation updated
- Add examples in docstrings

## Review Process

Your PR will be reviewed by maintainers:

1. **Code Review** - Check code quality, tests, documentation
2. **Testing** - Verify on different environments
3. **Approval** - Request changes or approve
4. **Merge** - Squash & merge to develop

**Timeline:** 24-48 hours typical

## Issues

### Report Bugs
1. Check existing issues first
2. Create detailed issue with:
   - Steps to reproduce
   - Expected vs actual behavior
   - Environment (OS, device, app version)
   - Screenshots/logs if applicable

### Request Features
1. Describe problem it solves
2. Explain use case
3. Suggest implementation (optional)

## Setting Up Development Environment

See [Setup Guide](./docs/SETUP.md) for detailed instructions.

## Style Guide

### Naming Conventions

**Backend:**
- Functions: `camelCase` → `getUserById`
- Classes: `PascalCase` → `UserController`
- Constants: `UPPER_SNAKE_CASE` → `MAX_USERS`
- Private methods: Leading underscore → `_validateInput`

**Mobile (Dart):**
- Classes: `PascalCase` → `UserModel`
- Functions: `camelCase` → `fetchUsers`
- Constants: `lowerCamelCase` → `defaultTimeout`
- Privates: Leading underscore → `_privateMethod`

**Admin (React):**
- Components: `PascalCase` → `UserTable`
- Hooks: `camelCase` starting with `use` → `useUser`
- Constants: `lowerCamelCase` → defaultSort

### Comments

```javascript
// Bad: Obvious comment
const name = 'Ali'; // Setting name to Ali

// Good: Explains why, not what
// Users from Bangladesh prefer Bengali UI, so we set default locale
const locale = 'bn_BD';
```

## Resources

- [Architecture Documentation](./docs/ARCHITECTURE.md)
- [API Documentation](./docs/API.md)
- [Deployment Guide](./docs/DEPLOYMENT.md)
- [Backend README](./backend/README.md)
- [Mobile README](./mobile/README.md)
- [Admin Dashboard README](./admin/README.md)

## Questions?

- Check existing issues/discussions
- Create new issue with `[Question]` label
- Join our Slack/Discord community

---

**Thank you for contributing to CraneConnect BD! 🙏**
