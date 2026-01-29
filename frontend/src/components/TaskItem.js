import React from 'react';

const TaskItem = ({ task, onEdit, onDelete, onStatusChange }) => {
  const priorityColors = {
    low: 'bg-green-100 text-green-800',
    medium: 'bg-yellow-100 text-yellow-800',
    high: 'bg-red-100 text-red-800',
  };

  const statusColors = {
    pending: 'bg-gray-100 text-gray-800',
    'in-progress': 'bg-blue-100 text-blue-800',
    completed: 'bg-green-100 text-green-800',
  };

  const formatDate = (date) => {
    if (!date) return 'No due date';
    return new Date(date).toLocaleDateString('en-US', {
      year: 'numeric',
      month: 'short',
      day: 'numeric',
    });
  };

  return (
    <div className="bg-white p-6 rounded-lg shadow-md hover:shadow-lg transition duration-200">
      <div className="flex justify-between items-start mb-3">
        <h3 className="text-xl font-bold text-gray-800">{task.title}</h3>
        <div className="flex gap-2">
          <span className={`px-3 py-1 rounded-full text-xs font-semibold ${priorityColors[task.priority]}`}>
            {task.priority.toUpperCase()}
          </span>
          <span className={`px-3 py-1 rounded-full text-xs font-semibold ${statusColors[task.status]}`}>
            {task.status.replace('-', ' ').toUpperCase()}
          </span>
        </div>
      </div>

      {task.description && (
        <p className="text-gray-600 mb-3">{task.description}</p>
      )}

      <div className="flex justify-between items-center">
        <div className="text-sm text-gray-500">
          <p>Due: {formatDate(task.dueDate)}</p>
        </div>

        <div className="flex gap-2">
          <select
            value={task.status}
            onChange={(e) => onStatusChange(task._id, e.target.value)}
            className="px-3 py-1 text-sm border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"
          >
            <option value="pending">Pending</option>
            <option value="in-progress">In Progress</option>
            <option value="completed">Completed</option>
          </select>
          
          <button
            onClick={() => onEdit(task)}
            className="bg-blue-500 hover:bg-blue-600 text-white px-4 py-1 rounded-lg text-sm transition duration-200"
          >
            Edit
          </button>
          
          <button
            onClick={() => onDelete(task._id)}
            className="bg-red-500 hover:bg-red-600 text-white px-4 py-1 rounded-lg text-sm transition duration-200"
          >
            Delete
          </button>
        </div>
      </div>
    </div>
  );
};

export default TaskItem;
