class GamesController < ApplicationController
  def new
    @letters = ("A".."Z").to_a.sample(10)
  end

  def score
    @word = params[:word].upcase
    @letters = params[:letters]
    raise
      #    The word can’t be built out of the original grid ❌
      #    error if letter from input is not included
      #    make word into an array of letters
      @word.chars.each do |letter|
        if @letters.include?(letter)
          true
        else
          false
        end
      end
    # The word is valid according to the grid, but is not a valid English word ❌
    # The word is valid according to the grid and is an English word ✅
  end
end



def score
  @word = params[:word]
  @letters = params[:letters]
  @word.split("").each do |letter|
    if @letters.include?(letter)
      # The word is valid according to the grid, but is not a valid English word
      #    # The word is valid according to the grid and is an English word
      @result = "Congratulations! #{@word.upcase} is a valid English word!"
    else
    # The word can’t be built out of the original grid
    #    # -> error if @word is not included in @letters
      @result = "Sorry, but #{@word.upcase} cannot be made from {@letters.chars}"
    end
  end
end
end
