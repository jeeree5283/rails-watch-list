class BookmarksController < ApplicationController
  def new
    @list = List.find(params[:list_id])
    @bookmark = Bookmark.new
  end

  # POST /lists/:list_id/bookmarks
  def create
    # #<Bookmark:0x000000012e57f560
    #     id: 1,
    #     comment: "randommmmmmmmmmm",
    #     movie_id: 2,
    #     list_id: 3,
    #     created_at: "2026-05-21 02:59:08.816362000 +0000",
    #     updated_at: "2026-05-21 02:59:08.816362000 +0000">

    @list = List.find(params[:list_id])
    @bookmark = Bookmark.new(params[:bookmark].permit(:comment, :movie_id))
    @bookmark.list = @list

    if @bookmark.save
      redirect_to "/lists/#{params[:list_id]}", status: :see_other
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @bookmark = Bookmark.find(params[:id])
    @bookmark.destroy
    redirect_to "/lists"
  end
end
