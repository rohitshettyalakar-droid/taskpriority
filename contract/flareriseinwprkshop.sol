// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TaskPriorityManager {

    // Task structure
    struct Task {
        uint id;
        string description;
        Priority priority;
        bool completed;
    }

    // Enum for priority levels
    enum Priority { Low, Medium, High }

    // Array to store all tasks
    Task[] public tasks;

    // Add a new task
    function addTask(string memory _description, Priority _priority) public {
        uint taskId = tasks.length;
        tasks.push(Task(taskId, _description, _priority, false));
    }

    // Mark a task as completed
    function completeTask(uint _taskId) public {
        require(_taskId < tasks.length, "Task does not exist");
        tasks[_taskId].completed = true;
    }

    // Get task count
    function getTotalTasks() public view returns (uint) {
        return tasks.length;
    }

    // Get details of a task
    function getTask(uint _taskId)
        public
        view
        returns (string memory description, Priority priority, bool completed)
    {
        require(_taskId < tasks.length, "Task does not exist");
        Task memory t = tasks[_taskId];
        return (t.description, t.priority, t.completed);
    }
}
