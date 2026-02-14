import React from "react";
import Select from "react-select";
import { get, post } from "../api";

function ShiftRow({ shift }) {
  const [isExpanded, setIsExpanded] = React.useState(false);
  const [jobs, setJobs] = React.useState([]);
  const [allJobs, setAllJobs] = React.useState([]);
  const [loading, setLoading] = React.useState(false);
  const [error, setError] = React.useState(null);

  const { employee, start_time, end_time } = shift.data.attributes;
  const employeeName = employee.data.attributes.name;

  const handleRowClick = () => {
    if (!isExpanded) {
      // Fetch both shift jobs and all available jobs when expanding
      setLoading(true);

      Promise.all([
        get(`/v1/shifts/${shift.data.id}/jobs_list`),
        get(`/v1/jobs`)
      ])
        .then(([jobsResponse, allJobsResponse]) => {
          setJobs(jobsResponse.data);
          setAllJobs(allJobsResponse.data);
          setIsExpanded(true);
          setLoading(false);
        })
        .catch((error) => {
          console.error("Failed to load jobs:", error);
          setLoading(false);
        });
    } else {
      // Collapse
      setIsExpanded(false);
    }
  };

  const handleAddJob = (selectedOption) => {
    if (!selectedOption) return;

    setError(null); // Clear any previous errors

    post(`/v1/shifts/${shift.data.id}/add_job`, {
      shift_job: {
        job_id: selectedOption.value
      }
    })
      .then((response) => {
        // Only refresh if successful
        return get(`/v1/shifts/${shift.data.id}/jobs_list`);
      })
      .then((jobsResponse) => {
        setJobs(jobsResponse.data);
        setError(null);
      })
      .catch((error) => {
        console.error("Failed to add job:", error);

        // Extract error message from Rails response
        if (error.errors && Array.isArray(error.errors)) {
          setError(error.errors.join(", "));
        } else if (error.message) {
          setError(error.message);
        } else {
          setError("Failed to add job. Please try again.");
        }
      });
  };

  return (
    <>
      <tr onClick={handleRowClick} style={{ cursor: 'pointer' }}>
        <td>{employeeName}</td>
        <td>{start_time}</td>
        <td>
          <i className="bi bi-plus-circle-fill" style={{ color: '#4caf50' }}></i>
        </td>
      </tr>
      {isExpanded && (
        <tr>
          <td colSpan="3" style={{ backgroundColor: '#f8f9fa', padding: '15px' }}>
            <div>
              <strong>Jobs Completed:</strong>
              {loading ? (
                <span> Loading...</span>
              ) : jobs.length > 0 ? (
                <ul style={{ marginBottom: '15px', marginTop: '10px' }}>
                  {jobs.map((job) => (
                    <li key={job.id}>{job.attributes.jobs}</li>
                  ))}
                </ul>
              ) : (
                <div style={{ marginBottom: '15px' }}> No jobs completed yet.</div>
              )}
            </div>

            {!loading && (
              <div style={{ marginTop: '15px' }}>
                <label className="form-label" style={{ marginBottom: '5px', display: 'block' }}>
                  Add Job:
                </label>
                <Select
                  options={allJobs
                    .filter((job) => !jobs.some((completedJob) => completedJob.attributes.jobs === job.attributes.name))
                    .map((job) => ({
                      value: job.id,
                      label: job.attributes.name
                    }))}
                  onChange={handleAddJob}
                  placeholder="Select a job to add..."
                  isClearable
                />
                {error && (
                  <div style={{ color: '#ff4757', marginTop: '10px', fontSize: '0.9rem' }}>
                    <strong>Error:</strong> {error}
                  </div>
                )}
              </div>
            )}
          </td>
        </tr>
      )}
    </>
  );
}

export default ShiftRow;
