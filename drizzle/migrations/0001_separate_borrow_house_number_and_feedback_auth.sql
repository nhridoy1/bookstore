ALTER TABLE public.book_borrows
  ADD COLUMN IF NOT EXISTS borrow_house_number text;

COMMENT ON COLUMN public.book_borrows.borrow_house_number IS 'House or building number entered separately from the borrow address.';

DROP POLICY IF EXISTS "Users can create own comments" ON public.book_comments;
CREATE POLICY "Users can create own comments"
  ON public.book_comments FOR INSERT TO authenticated
  WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can update own comments" ON public.book_comments;
CREATE POLICY "Users can update own comments"
  ON public.book_comments FOR UPDATE TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can delete own comments" ON public.book_comments;
CREATE POLICY "Users can delete own comments"
  ON public.book_comments FOR DELETE TO authenticated
  USING (auth.uid() = user_id);

DROP POLICY IF EXISTS "Admins can delete any comment" ON public.book_comments;
CREATE POLICY "Admins can delete any comment"
  ON public.book_comments FOR DELETE TO authenticated
  USING (public.has_role(auth.uid(), 'admin'::public.app_role));

DROP POLICY IF EXISTS "Publishers can delete any comment" ON public.book_comments;
CREATE POLICY "Publishers can delete any comment"
  ON public.book_comments FOR DELETE TO authenticated
  USING (public.has_role(auth.uid(), 'publisher'::public.app_role));

DROP POLICY IF EXISTS "Users can create own reviews" ON public.book_reviews;
CREATE POLICY "Users can create own reviews"
  ON public.book_reviews FOR INSERT TO authenticated
  WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can update own reviews" ON public.book_reviews;
CREATE POLICY "Users can update own reviews"
  ON public.book_reviews FOR UPDATE TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can delete own reviews" ON public.book_reviews;
CREATE POLICY "Users can delete own reviews"
  ON public.book_reviews FOR DELETE TO authenticated
  USING (auth.uid() = user_id);