function getUserPermissions(userId: number): Promise<string[]> {
  await return new Promise((resolve, reject) => {
    // Simulate an asynchronous operation to fetch user permissions
    setTimeout(() => {
      const permissions = ['read', 'write', 'execute']; // Simulated permissions
      resolve(permissions); // Resolve the promise with the fetched permissions
    }, 1000);
  });
}

async function main() {
  const userId = 123;
  try {
    const permissions = await getUserPermissions(userId);
    console.log(`User ${userId} has the following permissions: ${permissions}`);
  } catch (error) {
    console.error('Error fetching user permissions:', error);
  }
}

// You would typically call main() in your actual application code
main();

// Note: In TypeScript, you can use async/await directly without needing to use promises. However, you can still use promises if you prefer, which can be particularly useful in older JavaScript environments or when you need to work with older codebases that rely on promises. In such cases, you would use something like `resolve` and `reject` directly and return a promise from the function.


// const permissions = await getUserPermissions(userId);
  // return new Promise((resolve, reject) => {
  //   // Simulate an asynchronous operation to fetch user permissions
  //   setTimeout(() => {
  //     const permissions = ['read', 'write', 'execute']; //
  //   }, 1500)
  // });
}
