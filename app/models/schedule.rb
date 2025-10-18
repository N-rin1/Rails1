class Schedule < ApplicationRecord
  #バリデーション
  #必須項目
  validates :title, :start_date, :end_date, presence: true
  #文字数制限
  validates :title,length: {maximum: 20}
  validates :memo,length: {maximum: 500}
  #終了日は開始日より後
  validate :end_date_after_start_date
  private

  def end_date_after_start_date
    return if start_date.blank? || end_date.blank?

    if end_date < start_date
      errors.add(:end_date, "は開始日以降の日付を入力してください")
    end
  end
end
