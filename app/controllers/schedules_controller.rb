class SchedulesController < ApplicationController
  def index
    @schedule = Schedule.all
    @schedule_count = @schedule.count
    @today = Date.today.strftime("%Y/%m/%d")
  end

  def new
    @schedule = Schedule.new
  end

  def create
    @schedule = Schedule.new(params.require(:schedule).permit(:title,:start_date,:end_date,:all_day,:memo))
    if @schedule.save
      flash[:notice] = "予定を登録しました"
      redirect_to :schedules
    else
      flash[:alert] = "登録できませんでした"
      render "new",status: 
      :unprocessable_entity
    end
  end

  def show
    @schedule = Schedule.find(params[:id])
  end

  def edit
    @schedule = Schedule.find(params[:id])
  end

  def update
    @schedule = Schedule.find(params[:id])
    if @schedule.update(params.require(:schedule).permit(:title,:start_date,:end_date,:all_day,:memo))
      flash[:notice] = "予定を更新しました"
      redirect_to :schedules
    else
      render "edit",status:
      :unprocessable_entity
    end
  end

  def destroy
    @schedule = Schedule.find(params[:id])
    @schedule.destroy
    flash[:notice] = "予定を削除しました"
    redirect_to :schedules
  end

end
