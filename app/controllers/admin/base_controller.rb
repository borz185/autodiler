module Admin
  class BaseController < ApplicationController
    # Простая защита паролем (всплывающее окно браузера)
    # Логин: admin, Пароль: 12345
    #http_basic_authenticate_with name: "admin", password: "12345"
    
    layout "admin" # Используем отдельный макет для админки
  end
end