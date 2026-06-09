class BooksController < ApplicationController
  def top
  end
  
  def index
    @book = Book.new
    @books = Book.all
  end

  def edit
    @book = Book.find(params[:id])
  end

  def show
    @book = Book.find(params[:id])
  end

  def create
    book = Book.new(book_params)
    if book.save
       flash[:notice] = "Book was successfully created."
       redirect_to book_path(book.id)
    else
      flash.now[:alert] = "error: Book was not successfully created."
      @book = book
      @books = Book.all
      render :index, status: :unprocessable_entity
    end
  end

  def update
    book = Book.find(params[:id])
    if book.update(book_params)
      flash[:notice] = "Book was successfully updated."
      redirect_to book_path(book.id)
    else 
      flash.now[:alert] = "error prohibited this book from being saved"
      @book = book
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    book = Book.find(params[:id])
    book.destroy
    flash[:notice] = "Book was successfully destroyed."
    redirect_to books_path
  end


  private

  def book_params
    params.require(:book).permit(:title, :body)
  end

end
