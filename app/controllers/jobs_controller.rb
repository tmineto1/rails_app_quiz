class JobsController < ApplicationController
  skip_before_action :verify_authenticity_token

  def create
    job = Job.new(job_params)

    if job.save
      render json: { message: "job created" }
    end
  end

  def show
    job = Job.find_by(id: params[:id])
    if job
      render json: job
    else
      render json: { error: "Job not found" }, status: :not_found
    end
  end

  def index
    jobs = Job.all
    render json: jobs
  end
  
  private

  def job_params
    params.require(:job).permit(
      :url,
      :employer_name,
      :employer_description,
      :job_title,
      :job_description,
      :year_of_experience,
      :education_requirement,
      :industry,
      :base_salary,
      :employment_type_id
    )
  end
end

