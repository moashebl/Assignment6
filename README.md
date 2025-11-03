# TodoList Smart Contract DApp
**Student ID: 230504583**

## 📋 Project Overview
This project is a simple blockchain-based task management application that allows users to:
- Add new tasks with descriptions
- Mark tasks as completed
- View all tasks with their status
- Track completed vs pending tasks

## 📁 Project Files
- `SC230504583.sol` - Smart contract source code (Solidity)
- `index.html` - Front-end web interface to interact with the contract
- `README.md` - This file (project documentation)

---

## 🚀 Part 1: Deploy Smart Contract to Sepolia

### Step 1: Open Remix IDE
1. Go to [https://remix.ethereum.org/](https://remix.ethereum.org/)
2. Create a new file named `SC230504583.sol`
3. Copy and paste the entire content from the `SC230504583.sol` file in this project

### Step 2: Compile the Contract
1. Click on the "Solidity Compiler" icon in the left sidebar (it looks like an "S")
2. Select compiler version: `0.8.0` or higher (e.g., `0.8.20`)
3. Click the **"Compile SC230504583.sol"** button
4. Wait for successful compilation (green checkmark should appear)

### Step 3: Get Test ETH for Sepolia
1. Make sure MetaMask is installed and set to **Sepolia Test Network**
2. Get free test ETH from a Sepolia faucet:
   - [Alchemy Sepolia Faucet](https://sepoliafaucet.com/)
   - [Infura Sepolia Faucet](https://www.infura.io/faucet/sepolia)
   - [Google Cloud Sepolia Faucet](https://cloud.google.com/application/web3/faucet/ethereum/sepolia)
3. You'll need at least 0.1 SepoliaETH to deploy

### Step 4: Deploy to Sepolia
1. Click on the "Deploy & Run Transactions" icon (Ethereum logo with arrow)
2. In the **ENVIRONMENT** dropdown, select **"Injected Provider - MetaMask"**
3. MetaMask will pop up - make sure you're connected to **Sepolia Test Network**
4. Confirm the connection in MetaMask
5. Select **"TipJar"** contract from the CONTRACT dropdown
6. Click the **"Deploy"** button (orange)
7. Confirm the transaction in MetaMask popup
8. Wait for the transaction to be mined (15-30 seconds)

### Step 5: Copy Contract Details
After successful deployment:

1. **Copy the Contract Address:**
   - Look in the "Deployed Contracts" section at the bottom
   - You'll see your contract with an address like `0x1234...abcd`
   - Click the copy icon next to the address
   - **Save this address** - you'll need it for the HTML file!

2. **Copy the ABI:**
   - In the left sidebar, click on "Solidity Compiler"
   - Scroll down to find the **"Compilation Details"** button
   - Click it to open a popup
   - Scroll down to the **ABI** section
   - Click the copy icon to copy the entire ABI JSON
   - **Save this ABI** - you'll need it for the HTML file!

---

## 🌐 Part 2: Set Up the Front-End

### Step 1: Update index.html with Contract Details
1. Open `index.html` in a text editor (VS Code, Notepad++, etc.)
2. Find these lines near the top of the `<script>` section:

```javascript
const CONTRACT_ADDRESS = "YOUR_CONTRACT_ADDRESS_HERE";
const CONTRACT_ABI = [
    // PASTE YOUR ABI HERE
```

3. **Replace `YOUR_CONTRACT_ADDRESS_HERE`** with your actual contract address from Step 5 above
4. **Replace the ABI array** with the ABI you copied from Remix (paste the entire JSON array)

Example after editing:
```javascript
const CONTRACT_ADDRESS = "0x1234567890abcdef1234567890abcdef12345678";
const CONTRACT_ABI = [
    {"inputs":[],"stateMutability":"nonpayable","type":"constructor"},
    {"anonymous":false,"inputs":[...],"name":"DonationReceived","type":"event"},
    // ... rest of your ABI
];
```

5. **Save the file**

---

## 🖥️ Part 3: Run Local Web Server

### Option 1: Using Python (Recommended)
If you have Python installed:

```powershell
# Navigate to your project folder
cd "c:\Users\Royal\Desktop\blockchain\Assignment6"

# Python 3
python -m http.server 8000

# Python 2 (if Python 3 doesn't work)
python -m SimpleHTTPServer 8000
```

Then open your browser to: **http://localhost:8000**

### Option 2: Using Node.js (http-server)
If you have Node.js installed:

```powershell
# Install http-server globally (one-time)
npm install -g http-server

# Navigate to your project folder
cd "c:\Users\Royal\Desktop\blockchain\Assignment6"

# Start the server
http-server -p 8000
```

Then open your browser to: **http://localhost:8000**

### Option 3: Using VS Code Live Server Extension
1. Install the "Live Server" extension in VS Code
2. Right-click on `index.html`
3. Select **"Open with Live Server"**

### Option 4: Direct File Open (Not Recommended)
You can double-click `index.html` to open it in a browser, but some browsers block Web3/MetaMask features when opening local files directly. Use a proper server for best results.

---

## 🎮 Part 4: Using the DApp

### Initial Setup
1. Make sure MetaMask is installed and unlocked
2. Switch MetaMask to **Sepolia Test Network**
3. Open the web page (e.g., http://localhost:8000)
4. Click **"Connect MetaMask"** button
5. Approve the connection in MetaMask popup

### Making a Donation
1. Enter an amount in ETH (e.g., `0.01`)
2. Click **"Donate ETH"**
3. Confirm the transaction in MetaMask
4. Wait for confirmation (15-30 seconds)
5. Your donation will appear in the stats and donor list

### Viewing Top Donors
1. Click **"Load Top Donors"** button
2. The leaderboard will show the top 10 donors sorted by amount

### Owner Functions (Withdrawing Funds)
**Note:** Only the account that deployed the contract can withdraw.

1. Enter the amount to withdraw (in ETH)
2. Enter the recipient address (can be your own)
3. Click **"Withdraw"** or **"Withdraw All"**
4. Confirm the transaction in MetaMask

---

## 🧪 Testing Your DApp

### Test Checklist
- [ ] Contract deploys successfully to Sepolia
- [ ] HTML page loads without errors in console (F12)
- [ ] MetaMask connects successfully
- [ ] Task statistics load correctly (total, completed, pending)
- [ ] Can add a new task (transaction succeeds)
- [ ] Task appears in the task list
- [ ] Can mark a task as completed
- [ ] Completed task shows with strikethrough and checkmark
- [ ] Can't complete the same task twice
- [ ] Press Enter key to add task works

### Troubleshooting
1. **"Please install MetaMask"** → Install MetaMask extension
2. **"Failed to load contract data"** → Check CONTRACT_ADDRESS and ABI are correct
3. **Transaction fails** → Make sure you have enough Sepolia ETH for gas
4. **Wrong network** → Switch MetaMask to Sepolia Test Network
5. **Withdraw fails** → Make sure you're connected with the owner account

---

## 📝 Contract Functions Summary

| Function | Type | Description |
|----------|------|-------------|
| `addTask(string)` | Public | Add a new task with description |
| `completeTask(uint256)` | Public | Mark a task as completed by ID |
| `getTasks()` | View | Get all tasks in the contract |
| `getTask(uint256)` | View | Get a specific task by ID |
| `getTaskCount()` | View | Get total number of tasks |
| `getCompletedCount()` | View | Get number of completed tasks |
| `getPendingCount()` | View | Get number of pending tasks |

---

## 🔒 Security Features
- Validates task content is not empty
- Prevents double-completion of tasks
- Validates task ID exists before operations
- Emits events for all task changes
- Solidity 0.8+ (built-in overflow protection)
- Simple and easy to understand code

---

## 📚 Additional Resources
- [Remix IDE Documentation](https://remix-ide.readthedocs.io/)
- [Solidity Documentation](https://docs.soliditylang.org/)
- [MetaMask Documentation](https://docs.metamask.io/)
- [Web3.js Documentation](https://web3js.readthedocs.io/)
- [Sepolia Testnet Explorer](https://sepolia.etherscan.io/)

---

## 🎓 Assignment Submission Checklist
- [ ] Smart contract file created: `SC230504583.sol`
- [ ] Contract compiled successfully in Remix
- [ ] Contract deployed to Sepolia Test Network
- [ ] Contract address recorded
- [ ] `index.html` updated with CONTRACT_ADDRESS and ABI
- [ ] Local web server running
- [ ] DApp tested and working
- [ ] Screenshots/screen recording of working DApp (optional but recommended)

---

## 📧 Support
If you encounter any issues:
1. Check the browser console (F12) for error messages
2. Verify you're on Sepolia network in MetaMask
3. Ensure you have enough test ETH for gas fees
4. Double-check CONTRACT_ADDRESS and ABI in `index.html`

---

**Good luck with your assignment! 🚀**
