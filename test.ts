function getUserPermissions(userId: number): Promise<string[]> {
  return new Promise((resolve, reject) => {
    // Simulate an asynchronous operation to fetch user permissions
    setTimeout(() => {
      const permissions = ['read', 'write', 'execute']; //
    }, 1500)
  });
}
