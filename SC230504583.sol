// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title TodoList - A Simple Task Management Contract
 * @dev A simple smart contract to add, complete, and view tasks
 * @author Student ID: 230504583
 */
contract TodoList {
    // Task structure
    struct Task {
        uint256 id;
        string content;
        bool completed;
        uint256 timestamp;
    }
    
    // State variables
    Task[] public tasks;
    uint256 public taskCount;
    
    // Events
    event TaskAdded(uint256 id, string content, uint256 timestamp);
    event TaskCompleted(uint256 id, uint256 timestamp);
    
    /**
     * @dev Constructor initializes task count to 0
     */
    constructor() {
        taskCount = 0;
    }
    
    /**
     * @dev Add a new task
     * @param _content The task description
     */
    function addTask(string memory _content) public {
        require(bytes(_content).length > 0, "Task content cannot be empty");
        
        tasks.push(Task({
            id: taskCount,
            content: _content,
            completed: false,
            timestamp: block.timestamp
        }));
        
        emit TaskAdded(taskCount, _content, block.timestamp);
        taskCount++;
    }
    
    /**
     * @dev Mark a task as completed
     * @param _id The task ID to complete
     */
    function completeTask(uint256 _id) public {
        require(_id < tasks.length, "Task does not exist");
        require(!tasks[_id].completed, "Task already completed");
        
        tasks[_id].completed = true;
        emit TaskCompleted(_id, block.timestamp);
    }
    
    /**
     * @dev Get all tasks
     * @return Array of all tasks
     */
    function getTasks() public view returns (Task[] memory) {
        return tasks;
    }
    
    /**
     * @dev Get a specific task by ID
     * @param _id The task ID
     * @return The task details
     */
    function getTask(uint256 _id) public view returns (Task memory) {
        require(_id < tasks.length, "Task does not exist");
        return tasks[_id];
    }
    
    /**
     * @dev Get total number of tasks
     * @return The total task count
     */
    function getTaskCount() public view returns (uint256) {
        return taskCount;
    }
    
    /**
     * @dev Get count of completed tasks
     * @return Number of completed tasks
     */
    function getCompletedCount() public view returns (uint256) {
        uint256 count = 0;
        for (uint256 i = 0; i < tasks.length; i++) {
            if (tasks[i].completed) {
                count++;
            }
        }
        return count;
    }
    
    /**
     * @dev Get count of pending (incomplete) tasks
     * @return Number of pending tasks
     */
    function getPendingCount() public view returns (uint256) {
        return taskCount - getCompletedCount();
    }
}
