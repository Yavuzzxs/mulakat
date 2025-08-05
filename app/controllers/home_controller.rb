require 'aes'

class HomeController < ApplicationController
  def index
  end

  def upload
    if params[:encrypted_file].present?
      uploaded_file = params[:encrypted_file]
      encrypted_data = uploaded_file.read
      #iv-yok-
      key = "manus"
      begin
        decrypted_text = AES.decrypt(encrypted_data, key)
        flash[:decrypted_content] = decrypted_text
      rescue => e
        flash[:error_message] = "OLMADI 1 #{e.message}"
      end
    else
      flash[:error_message] = "OLMADI 2"
    end
  
    redirect_to root_path 
  end
end