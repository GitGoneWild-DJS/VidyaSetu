# Contributing to Vidya Setu

Thank you for your interest in contributing to Vidya Setu! We welcome contributions from the community.

## 📋 Code of Conduct

By participating in this project, you agree to maintain a respectful and collaborative environment for all contributors.

## 🚀 How to Contribute

### Reporting Bugs

1. Check if the bug has already been reported in [Issues](https://github.com/N1KH1LT0X1N/ggw-vidyasetu/issues)
2. If not, create a new issue with:
   - Clear title and description
   - Steps to reproduce
   - Expected vs actual behavior
   - Screenshots (if applicable)
   - Environment details (OS, Node version, browser)

### Suggesting Features

1. Check existing issues and discussions
2. Create a new issue with the `enhancement` label
3. Describe the feature and its benefits
4. Include mockups or examples if possible

### Pull Requests

1. **Fork the repository** and create your branch from `main`
   ```bash
   git checkout -b feature/AmazingFeature
   ```

2. **Make your changes**
   - Write clear, commented code
   - Follow existing code style
   - Update documentation if needed

3. **Test your changes**
   - Ensure all existing tests pass
   - Add tests for new features
   - Test in multiple browsers/environments

4. **Commit your changes**
   ```bash
   git commit -m 'Add some AmazingFeature'
   ```
   - Use clear, descriptive commit messages
   - Reference issue numbers when applicable

5. **Push to your fork**
   ```bash
   git push origin feature/AmazingFeature
   ```

6. **Open a Pull Request**
   - Provide a clear description of changes
   - Link related issues
   - Include screenshots for UI changes

## 💻 Development Setup

1. Clone your fork
   ```bash
   git clone https://github.com/YOUR_USERNAME/ggw-vidyasetu.git
   ```

2. Install dependencies
   ```bash
   npm install
   ```

3. Set up environment variables (see README.md)

4. Start development servers
   ```bash
   # Backend
   cd backend && node server.js
   
   # Frontend (in new terminal)
   npm run dev
   ```

## 📝 Coding Guidelines

### JavaScript/React
- Use ES6+ features
- Follow functional component patterns
- Use meaningful variable/function names
- Add comments for complex logic
- Keep components small and focused

### File Organization
- Place components in `src/components/`
- Place styles in `src/styles/`
- Place backend routes in `backend/routes/`
- Place models in `backend/models/`

### Git Commit Messages
- Use present tense ("Add feature" not "Added feature")
- Use imperative mood ("Move cursor to..." not "Moves cursor to...")
- Reference issues and pull requests
- First line: brief summary (50 chars or less)
- Detailed explanation in body (if needed)

Example:
```
Add student search functionality

- Implement search API endpoint
- Add search UI component
- Include filters for department and year
- Fixes #123
```

## 🧪 Testing

Before submitting a PR:
- Test all functionality manually
- Ensure no console errors
- Check responsive design
- Verify API endpoints work correctly
- Test with different user roles

## 📚 Documentation

- Update README.md for new features
- Document new API endpoints
- Add JSDoc comments for functions
- Update environment variable examples

## 🔍 Review Process

1. Maintainers will review your PR
2. Address any requested changes
3. Once approved, your PR will be merged
4. Your contribution will be credited

## 🎯 Priority Areas

We especially welcome contributions in:
- Bug fixes
- Performance improvements
- Documentation enhancements
- Test coverage
- Accessibility improvements
- UI/UX enhancements
- Chatbot conversation improvements and multilingual support
- New chatbot intents and responses

## ❓ Questions?

Feel free to:
- Open a discussion on GitHub
- Comment on relevant issues
- Reach out to maintainers

## 🙏 Thank You!

Every contribution, no matter how small, is valuable and appreciated!

---

**Happy Coding! 🚀**
