Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798275973;
	b=AO2+snBCpLYOFcO96+yAwCj5ghH54p9GKJPXqNaJwLQQysfki7OQiPjNVEWhUvMchCV9
	 Iuu+zGHqr/LFG89kXIqFHx81EvAsDduADQb8qgzuxKZPpUXwIw7Gz+rT7vu9u5sZb/WdR
	 0XE3EAeXYhzD3upyUQBNQ+s0+q6sJAHDSVWrfmPnHeEneREwruUTfoiDls0R6m9YOP8pN
	 kYqB/qFMn+pfh9Ss7Ta3XQMoKqE4gIrDiFOIcphoWYN+20X7upPfNPsLqkbOqWVHc74VQ
	 g0X/FBKuzTFSMDZ2MDsxLdte3GlucusxYfrvfz/kl59yY7K75AC+5sB37KvMJOrwIxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798275973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dyMwYP9ChmSLU1ztB6DGXf3fpdXYphMJiCErpRBU5TI=;
	b=TTOzswdfKbln40Xvms21nbToAB7DrziXQ69WPzfNcVD5TeiSYcc8JfY6dk0i603GAuYl
	 HrsVL0QVLFiJ8Fo0S1BAMjaJIh4ZO1YWpyQl4/GJJSqxhPUHmTpAxcK1ZLxeI5IsBqyEW
	 7hQiIc2+LUIcMl381VNgevDYTIDgEvGMhSG3VEDy0PqOpZsEFPBaE2llqChJWTMPf/Fny
	 lvBX0oAo6wP1Aveilp1gTlSqip7oJqKxLmdI8G/+i26tWyzhKQ+mWVVsp4C1rHphzw4Qp
	 6suw06h5vl9Ch0HoDzr25bbcx/cLYdYM8nUfIuNADi1plaSnwYt94p9NAd/kL9zgrtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QsiJeSwT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1A2606A31A
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 09:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA1A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QsiJeSwT
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-72fdbc0d8d6so1231200eaf.3
        for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 01:06:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798275972; cv=none;
        d=google.com; s=arc-20260327;
        b=J9PeMDCwoncQoABJmVNdkXVH7fgd37Dz6t9VI5vbdX948pbnACJGgYyAZ9Qp6TTcyi
         yRkFwK5kpGyyUc4B9RTSyDUr13uBaH1a7QOasK3g6CoTw/LkMOVfSTy2bgyWFMYfET1o
         E0dNowOQIktVBZMy7Cnl+srF4tDOj7Tn+GsBFh7EyyrfTDpfPFvQfyNuro4eVtILwVvv
         E0EjlzRS1DilyIPT/VsC6x/NbuOe2lMd01bWSzA8KV/UpaHRF6+fX2BKNMxPGqB+ZH9w
         qTj/ruR5jyf26ij4ytwHAsTgDuTi0doIGcPrFhmBzwtGg1Sex7hEXOzqXH9IGqVt7qZI
         y6tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dyMwYP9ChmSLU1ztB6DGXf3fpdXYphMJiCErpRBU5TI=;
        fh=ces5Mgv1ZLKr3Pws32iXk+jfnBA0n/z2N0Ax/2+8kqM=;
        b=FO/I3UmO/TaoXZc6mpNfQsm3g6fidJBadrvhwk+n/J7JbOTtUO9aAN/pbTiYf4p3ic
         qouN1KHJv00RPcx3ISLAH1pWzV0q9f7oLS5l0v0k3xF/ytBj/Y+AEDekbQKCKmUs1j3n
         XfxAC3IVu3AOi/ESdwAOFAh22rrn1GVDJOfDRgowD1wWuqVdATPeqztORRtZpD5reXTg
         3A7D8BHIfHt6ZQsEJS9LSohwUYQeE6j60hamb3HmbMItiwVoZ5TQtOLYBn/ld84eC0X4
         i4WTtF9dNb2QC8mrO9FefwXQ7psbmMN0GrNDVUreuvwFvgbM4F1eQ00wS8LhiaTxQ9yi
         Xpgw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798275972; x=1798880772; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dyMwYP9ChmSLU1ztB6DGXf3fpdXYphMJiCErpRBU5TI=;
        b=QsiJeSwTggMkTFjZIU1dCe3V+96SOQYyeWDxvXEkLdPcAzPyNnZMCUROchgOd6mNPD
         SLAbMtlK2NyvLwUnSUlWdpxjBAPAi1bmk0YTB8jFqwLJajKt3JTcgSSuK0K9C07xqlGR
         HLOuVXKPHO7kqB1W3SR5AboBI7FV+VlS/UtVAOCsQIAbq1oK7S+tcDrIC7sTZEqRUX4u
         S7gXYLBHkeILj6ChQzxeRzNRsyEX05eQ5eq7+McyQzopNbVYtmxjm/Dw6jbnFbI+9Ylz
         6RdYznf79tRisV4Dw1JKeoaty3znhHoB8CkVFYCSBsppdvJr6iDVzqalM+CYjQtepKof
         DZ8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798275972; x=1798880772;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dyMwYP9ChmSLU1ztB6DGXf3fpdXYphMJiCErpRBU5TI=;
        b=TyQe1zJWDrJAa51rKE9HAsy+BUjFPL7gIs02P8G4CJIZGoL+9LY2i1e0DglnLA8ms5
         wKLZctRBZvVbgpX6l4+YM5yqq1+zOrYHm6M5pRGiN9FEsx6WAHK32obdL7rvxCSRe3J4
         3RweQzMkO4lQtkFB866Y+CyXEEFwxc7a4XKRRAZd1qEUg/3jZhJfYNS+Kfuyb+gcMWb5
         Un999GHq5cixoQrmPf5nD4bMuYlxqurRFUiu7BZVjBcMZwtH50k66pguQ+vltFcJOpGO
         Xsjit3TTx1017Sd4RNkdl3kP13dB5r/RI0bPHPJiPOMKCDEmsGppzhrvP4rHwwgFmCIP
         gpyQ==
X-Forwarded-Encrypted: i=1; AL+hErFvwINwquUul5JgwHVQtYVqD8RILv/hLVpNwexZ85RUyCoIBjFmE1JSRbcTnlZQtkRaU7Vuh6c=@lists.linux.dev
X-Gm-Message-State: AB4q+uGaWvl+XP13PepGZJo+dsRoY3FiU+hvu8OG23MmdR2PXLxu+Q6X
	aA1TnmYJAFysoargecXCwHR0dJY8q9iavIDag2bYo6HvIhwYJ0t7XbiEBVbkdCEK1VY0bGUJLQc
	R1qsfoQ8P1yUnrVgn+CnNQHruqzDlforVZxFxcE4f
X-Gm-Gg: AZFdTZcvl07eyp6PGxfm2G3VZpIQEkONj+XoXfzIJ/Z6rNtR7bH3TxMVpgwwzHCyaY3
	UQdvVGNHyFashalLu0G65FCXGsDOeEpZe0HT5fh6qE1ncwhhUG7n1CLlSF2HP89zaRXPSSG/H7M
	wOnd1LvEi48cXNyuxlZM9cWy/6ZYvb6Zw/Ll+aNpqju/1IRNnzHYFq/FL5fpaBPTPqc37S+BgnU
	NcjP5JL/JsJFRLW6gOeNih6okxL36n8AVNZvP0MkLBFOe39uiOfU5alhJbLSYhTzeox/uDoiUeF
	DJNHJ54PluX69REnKIR7S7Q1+u7zRogSe5qe6Kjr0E4I1z9tQl1GqMlEmi0xmO+yaXaWsqOsKbL
	aOYV+qL1R4wg14ddoAUt8wbkgf36+zIw79A8+DnXCfDnSc+vhVtKzBjR8g08ThqaXv1mm61a8JC
	RkVWmToJQYXDBTZsXy/kHQCHHbpSEzBk6jMtYtO9GJBBLV/jt8Et42GgnkD7+OrQcsUY4RoBE0I
	1MDv0lm/vTXmVFlr3LWFuV0AmSsBnWKGCRqN06v/qLkfsoVCmxu7g==
X-Received: by 2002:a05:6820:189b:b0:72e:2204:87f2 with SMTP id
 006d021491bc7-73ac667bd22mr10885854eaf.54.1798275971263; Sat, 26 Dec 2026
 01:06:11 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <09b7d271-132f-4267-9d44-f9ef3ff91155@mail.kernel.org>
In-Reply-To: <09b7d271-132f-4267-9d44-f9ef3ff91155@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Sat, 26 Dec 2026 10:05:59 +0100
X-Gm-Features: Aa3M54qMpbJ1zxz5Eq7gA7pUEcXIC_kqSRPA6hLy_B-0EqRexn7yAWAY1ugDDjQ
Message-ID: <CANp29Y7=6sjc9726Joswa7L8DGX5iwxCj+YFdnFZ23VH9ia3CA@mail.gmail.com>
Subject: Re: [PATCH RFC] media: vivid: update bytesperline and align height on selection
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz reject

On Sat, Dec 26, 2026 at 9:02=E2=80=AFAM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> In vivid_vid_cap_s_selection(), handling V4L2_SEL_TGT_CROP when the captu=
re
> queue is not busy can enlarge dev->fmt_cap_rect.width and
> dev->compose_cap.width across all three branches (has_scaler_cap,
> has_compose_cap, and the fallback branch) without updating
> dev->tpg.bytesperline[]. The subsequent call to tpg_s_crop_compose()
> propagates the wider compose rectangle to tpg, while vid_cap_queue_setup(=
)
> allocates buffers using the smaller stale stride returned by
> tpg_g_line_width(). During streaming, tpg_fill_plane_buffer() writes the
> wider rows using that stale stride, triggering a vmalloc out-of-bounds
> write (and subsequent page fault) in tpg_fill_plane_pattern().
>
> In addition, vivid_vid_cap_s_selection() and vivid_update_format_cap() ca=
n
> store a height in dev->fmt_cap_rect.height and dev->tpg.buf_height that i=
s
> not aligned to the format's vertical subsampling factor (vdiv), bypassing
> the alignment enforced by vivid_try_fmt_vid_cap(). Dividing an even frame
> height by 2 for V4L2_FIELD_HAS_T_OR_B fields, or by MAX_ZOOM when scaling=
,
> can produce an odd height for vertically subsampled formats where buffer
> allocation truncates the chroma plane size while tpg_fill_plane_buffer()
> writes an extra chroma line. The video output path has the same missing
> stride update in vivid_vid_out_s_selection() under V4L2_SEL_TGT_COMPOSE a=
nd
> lacks vdiv height alignment in vivid_update_format_out(),
> vivid_try_fmt_vid_out(), and vivid_vid_out_s_selection().
>
> Add a vivid_vid_vdiv() helper and extend vivid_vid_adjust_sel() to accept=
 a
> height alignment parameter h_align instead of hardcoding 2-pixel alignmen=
t,
> preserving the existing V4L2_SEL_FLAG_LE and V4L2_SEL_FLAG_GE checks. In
> vivid_vid_cap_s_selection(), align crop heights to max(2, vdiv * factor),
> align compose heights to max(2, vdiv), round min_rect.height up to vdiv i=
n
> the has_scaler_cap branch, consolidate tpg_s_buf_height() after the crop
> branches, and raise each buffer's stride via tpg_s_bytesperline() if it i=
s
> smaller than the minimum required for the updated dev->fmt_cap_rect.width=
.
> Using tpg_s_bytesperline() keeps derived plane strides consistent for
> single-buffer multi-plane formats, and only raising strides when too smal=
l
> preserves larger custom bytesperline values set via VIDIOC_S_FMT.
>
> Apply the corresponding changes to vivid_update_format_cap() (including
> updating tpg_s_buf_height() and tpg_s_crop_compose()),
> vivid_update_format_out(), vivid_try_fmt_vid_out(), and
> vivid_vid_out_s_selection(). In vivid_vid_out_s_selection(), also map cro=
p
> inside fmt in the has_scaler_out branch, raise dev->bytesperline_out[] to
> at least the minimum stride for buffer planes, and recompute derived plan=
e
> strides from plane 0 to match vivid_s_fmt_vid_out().
>
> Fixes: ef834f7836ec ("[media] vivid: add the video capture and output par=
ts")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot
> Reported-by: syzbot+6cbbbd985b3b50bdb55e@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D6cbbbd985b3b50bdb55e
> Link: https://syzkaller.appspot.com/ai_job?id=3D686a4464-63df-4b72-b46a-8=
ff440342bca
> To: "Hans Verkuil" <hverkuil@kernel.org>
> To: <linux-media@vger.kernel.org>
> To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
> To: "Hans Verkuil" <hans.verkuil@cisco.com>
>
> ---
> diff --git a/drivers/media/test-drivers/vivid/vivid-vid-cap.c b/drivers/m=
edia/test-drivers/vivid/vivid-vid-cap.c
> index 147af0f9b..4d26e61c8 100644
> --- a/drivers/media/test-drivers/vivid/vivid-vid-cap.c
> +++ b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
> @@ -454,9 +454,20 @@ void vivid_update_format_cap(struct vivid_dev *dev, =
bool keep_controls)
>         dev->crop_cap =3D dev->src_rect;
>         dev->crop_bounds_cap =3D dev->src_rect;
>         dev->compose_cap =3D dev->crop_cap;
> -       if (V4L2_FIELD_HAS_T_OR_B(dev->field_cap))
> -               dev->compose_cap.height /=3D 2;
> +       if (V4L2_FIELD_HAS_T_OR_B(dev->field_cap)) {
> +               dev->compose_cap.height =3D
> +                       rounddown(dev->compose_cap.height / 2,
> +                                 vivid_vid_vdiv(dev->fmt_cap));
> +               dev->crop_cap.height =3D dev->compose_cap.height * 2;
> +       } else {
> +               dev->compose_cap.height =3D
> +                       rounddown(dev->compose_cap.height,
> +                                 vivid_vid_vdiv(dev->fmt_cap));
> +               dev->crop_cap.height =3D dev->compose_cap.height;
> +       }
>         dev->fmt_cap_rect =3D dev->compose_cap;
> +       tpg_s_buf_height(&dev->tpg, dev->fmt_cap_rect.height);
> +       tpg_s_crop_compose(&dev->tpg, &dev->crop_cap, &dev->compose_cap);
>         tpg_s_video_aspect(&dev->tpg, vivid_get_video_aspect(dev));
>         tpg_s_pixel_aspect(&dev->tpg, vivid_get_pixel_aspect(dev));
>         tpg_update_mv_step(&dev->tpg);
> @@ -570,7 +581,6 @@ int vivid_try_fmt_vid_cap(struct file *file, void *pr=
iv,
>         const struct vivid_fmt *fmt;
>         unsigned bytesperline, max_bpl;
>         unsigned factor =3D 1;
> -       unsigned int vdiv =3D 1;
>         unsigned w, h;
>         unsigned p;
>         bool user_set_csc =3D !!(mp->flags & V4L2_PIX_FMT_FLAG_SET_CSC);
> @@ -631,9 +641,7 @@ int vivid_try_fmt_vid_cap(struct file *file, void *pr=
iv,
>          * so the generator writes one line past the end of the buffer.
>          * Round the height down to keep both in sync.
>          */
> -       for (p =3D 0; p < fmt->planes; p++)
> -               vdiv =3D max(vdiv, fmt->vdownsampling[p]);
> -       mp->height =3D rounddown(mp->height, vdiv);
> +       mp->height =3D rounddown(mp->height, vivid_vid_vdiv(fmt));
>
>         /* This driver supports custom bytesperline values */
>
> @@ -932,6 +940,8 @@ int vivid_vid_cap_s_selection(struct file *file, void=
 *priv, struct v4l2_selecti
>         struct v4l2_rect *crop =3D &dev->crop_cap;
>         struct v4l2_rect *compose =3D &dev->compose_cap;
>         unsigned factor =3D V4L2_FIELD_HAS_T_OR_B(dev->field_cap) ? 2 : 1=
;
> +       unsigned int vdiv =3D vivid_vid_vdiv(dev->fmt_cap);
> +       unsigned int h_align, p;
>         int ret;
>
>         if (!dev->has_crop_cap && !dev->has_compose_cap)
> @@ -945,11 +955,13 @@ int vivid_vid_cap_s_selection(struct file *file, vo=
id *priv, struct v4l2_selecti
>         case V4L2_SEL_TGT_CROP:
>                 if (!dev->has_crop_cap)
>                         return -EINVAL;
> -               ret =3D vivid_vid_adjust_sel(s->flags, &s->r);
> +               h_align =3D max(2U, vdiv * factor);
> +               ret =3D vivid_vid_adjust_sel(s->flags, &s->r, h_align);
>                 if (ret)
>                         return ret;
>                 v4l2_rect_set_min_size(&s->r, &vivid_min_rect);
>                 v4l2_rect_set_max_size(&s->r, &dev->src_rect);
> +               s->r.height =3D rounddown(s->r.height, h_align);
>                 v4l2_rect_map_inside(&s->r, &dev->crop_bounds_cap);
>                 s->r.top /=3D factor;
>                 s->r.height /=3D factor;
> @@ -963,7 +975,7 @@ int vivid_vid_cap_s_selection(struct file *file, void=
 *priv, struct v4l2_selecti
>                         struct v4l2_rect min_rect =3D {
>                                 0, 0,
>                                 s->r.width / MAX_ZOOM,
> -                               s->r.height / MAX_ZOOM
> +                               roundup(s->r.height / MAX_ZOOM, vdiv)
>                         };
>
>                         v4l2_rect_set_min_size(&fmt, &min_rect);
> @@ -978,7 +990,6 @@ int vivid_vid_cap_s_selection(struct file *file, void=
 *priv, struct v4l2_selecti
>                         }
>                         v4l2_rect_map_inside(compose, &fmt);
>                         dev->fmt_cap_rect =3D fmt;
> -                       tpg_s_buf_height(&dev->tpg, fmt.height);
>                 } else if (dev->has_compose_cap) {
>                         struct v4l2_rect fmt =3D dev->fmt_cap_rect;
>
> @@ -987,7 +998,6 @@ int vivid_vid_cap_s_selection(struct file *file, void=
 *priv, struct v4l2_selecti
>                             vb2_is_busy(&dev->vb_vid_cap_q))
>                                 return -EBUSY;
>                         dev->fmt_cap_rect =3D fmt;
> -                       tpg_s_buf_height(&dev->tpg, fmt.height);
>                         v4l2_rect_set_size_to(compose, &s->r);
>                         v4l2_rect_map_inside(compose, &dev->fmt_cap_rect)=
;
>                 } else {
> @@ -997,7 +1007,15 @@ int vivid_vid_cap_s_selection(struct file *file, vo=
id *priv, struct v4l2_selecti
>                         v4l2_rect_set_size_to(&dev->fmt_cap_rect, &s->r);
>                         v4l2_rect_set_size_to(compose, &s->r);
>                         v4l2_rect_map_inside(compose, &dev->fmt_cap_rect)=
;
> -                       tpg_s_buf_height(&dev->tpg, dev->fmt_cap_rect.hei=
ght);
> +               }
> +               tpg_s_buf_height(&dev->tpg, dev->fmt_cap_rect.height);
> +               for (p =3D 0; p < tpg_g_buffers(&dev->tpg); p++) {
> +                       unsigned int min_bpl =3D
> +                               (dev->fmt_cap_rect.width *
> +                                dev->fmt_cap->bit_depth[p]) >> 3;
> +
> +                       if (tpg_g_bytesperline(&dev->tpg, p) < min_bpl)
> +                               tpg_s_bytesperline(&dev->tpg, p, min_bpl)=
;
>                 }
>                 s->r.top *=3D factor;
>                 s->r.height *=3D factor;
> @@ -1006,7 +1024,7 @@ int vivid_vid_cap_s_selection(struct file *file, vo=
id *priv, struct v4l2_selecti
>         case V4L2_SEL_TGT_COMPOSE:
>                 if (!dev->has_compose_cap)
>                         return -EINVAL;
> -               ret =3D vivid_vid_adjust_sel(s->flags, &s->r);
> +               ret =3D vivid_vid_adjust_sel(s->flags, &s->r, max(2U, vdi=
v));
>                 if (ret)
>                         return ret;
>                 v4l2_rect_set_min_size(&s->r, &vivid_min_rect);
> diff --git a/drivers/media/test-drivers/vivid/vivid-vid-common.c b/driver=
s/media/test-drivers/vivid/vivid-vid-common.c
> index 786a1aa3b..8b61a7c5c 100644
> --- a/drivers/media/test-drivers/vivid/vivid-vid-common.c
> +++ b/drivers/media/test-drivers/vivid/vivid-vid-common.c
> @@ -915,7 +915,8 @@ int fmt_sp2mp_func(struct file *file, void *priv,
>         return ret;
>  }
>
> -int vivid_vid_adjust_sel(unsigned flags, struct v4l2_rect *r)
> +int vivid_vid_adjust_sel(unsigned int flags, struct v4l2_rect *r,
> +                        unsigned int h_align)
>  {
>         unsigned w =3D r->width;
>         unsigned h =3D r->height;
> @@ -925,11 +926,11 @@ int vivid_vid_adjust_sel(unsigned flags, struct v4l=
2_rect *r)
>         h &=3D 0xffff;
>         if (!(flags & V4L2_SEL_FLAG_LE)) {
>                 w++;
> -               h++;
> +               h +=3D h_align - 1;
>                 if (w < 2)
>                         w =3D 2;
> -               if (h < 2)
> -                       h =3D 2;
> +               if (h < h_align)
> +                       h =3D h_align;
>         }
>         if (!(flags & V4L2_SEL_FLAG_GE)) {
>                 if (w > MAX_WIDTH)
> @@ -938,8 +939,8 @@ int vivid_vid_adjust_sel(unsigned flags, struct v4l2_=
rect *r)
>                         h =3D MAX_HEIGHT;
>         }
>         w =3D w & ~1;
> -       h =3D h & ~1;
> -       if (w < 2 || h < 2)
> +       h =3D rounddown(h, h_align);
> +       if (w < 2 || h < h_align)
>                 return -ERANGE;
>         if (w > MAX_WIDTH || h > MAX_HEIGHT)
>                 return -ERANGE;
> diff --git a/drivers/media/test-drivers/vivid/vivid-vid-common.h b/driver=
s/media/test-drivers/vivid/vivid-vid-common.h
> index fb5878174..d7b4c1b05 100644
> --- a/drivers/media/test-drivers/vivid/vivid-vid-common.h
> +++ b/drivers/media/test-drivers/vivid/vivid-vid-common.h
> @@ -28,7 +28,17 @@ bool vivid_vid_can_loop(struct vivid_dev *dev);
>  void vivid_send_source_change(struct vivid_dev *dev, unsigned int type);
>  void vivid_send_input_source_change(struct vivid_dev *dev, unsigned int =
input_index);
>
> -int vivid_vid_adjust_sel(unsigned flags, struct v4l2_rect *r);
> +static inline unsigned int vivid_vid_vdiv(const struct vivid_fmt *fmt)
> +{
> +       unsigned int vdiv =3D 1, p;
> +
> +       for (p =3D 0; p < fmt->planes; p++)
> +               vdiv =3D max(vdiv, fmt->vdownsampling[p]);
> +       return vdiv;
> +}
> +
> +int vivid_vid_adjust_sel(unsigned int flags, struct v4l2_rect *r,
> +                        unsigned int h_align);
>
>  int vivid_enum_fmt_vid(struct file *file, void  *priv, struct v4l2_fmtde=
sc *f);
>  int vidioc_g_std(struct file *file, void *priv, v4l2_std_id *id);
> diff --git a/drivers/media/test-drivers/vivid/vivid-vid-out.c b/drivers/m=
edia/test-drivers/vivid/vivid-vid-out.c
> index 23e1d5a18..fd0f8b308 100644
> --- a/drivers/media/test-drivers/vivid/vivid-vid-out.c
> +++ b/drivers/media/test-drivers/vivid/vivid-vid-out.c
> @@ -270,8 +270,17 @@ void vivid_update_format_out(struct vivid_dev *dev)
>         dev->compose_out =3D dev->sink_rect;
>         dev->compose_bounds_out =3D dev->sink_rect;
>         dev->crop_out =3D dev->compose_out;
> -       if (V4L2_FIELD_HAS_T_OR_B(dev->field_out))
> -               dev->crop_out.height /=3D 2;
> +       if (V4L2_FIELD_HAS_T_OR_B(dev->field_out)) {
> +               dev->crop_out.height =3D
> +                       rounddown(dev->crop_out.height / 2,
> +                                 vivid_vid_vdiv(dev->fmt_out));
> +               dev->compose_out.height =3D dev->crop_out.height * 2;
> +       } else {
> +               dev->crop_out.height =3D
> +                       rounddown(dev->crop_out.height,
> +                                 vivid_vid_vdiv(dev->fmt_out));
> +               dev->compose_out.height =3D dev->crop_out.height;
> +       }
>         dev->fmt_out_rect =3D dev->crop_out;
>         for (p =3D 0; p < dev->fmt_out->planes; p++)
>                 dev->bytesperline_out[p] =3D
> @@ -398,6 +407,8 @@ int vivid_try_fmt_vid_out(struct file *file, void *pr=
iv,
>                 mp->height =3D r.height / factor;
>         }
>
> +       mp->height =3D rounddown(mp->height, vivid_vid_vdiv(fmt));
> +
>         /* This driver supports custom bytesperline values */
>
>         mp->num_planes =3D fmt->buffers;
> @@ -684,6 +695,8 @@ int vivid_vid_out_s_selection(struct file *file, void=
 *priv, struct v4l2_selecti
>         struct v4l2_rect *crop =3D &dev->crop_out;
>         struct v4l2_rect *compose =3D &dev->compose_out;
>         unsigned factor =3D V4L2_FIELD_HAS_T_OR_B(dev->field_out) ? 2 : 1=
;
> +       unsigned int vdiv =3D vivid_vid_vdiv(dev->fmt_out);
> +       unsigned int h_align, p;
>         int ret;
>
>         if (!dev->has_crop_out && !dev->has_compose_out)
> @@ -695,7 +708,7 @@ int vivid_vid_out_s_selection(struct file *file, void=
 *priv, struct v4l2_selecti
>         case V4L2_SEL_TGT_CROP:
>                 if (!dev->has_crop_out)
>                         return -EINVAL;
> -               ret =3D vivid_vid_adjust_sel(s->flags, &s->r);
> +               ret =3D vivid_vid_adjust_sel(s->flags, &s->r, max(2U, vdi=
v));
>                 if (ret)
>                         return ret;
>                 v4l2_rect_set_min_size(&s->r, &vivid_min_rect);
> @@ -742,11 +755,13 @@ int vivid_vid_out_s_selection(struct file *file, vo=
id *priv, struct v4l2_selecti
>         case V4L2_SEL_TGT_COMPOSE:
>                 if (!dev->has_compose_out)
>                         return -EINVAL;
> -               ret =3D vivid_vid_adjust_sel(s->flags, &s->r);
> +               h_align =3D max(2U, vdiv * factor);
> +               ret =3D vivid_vid_adjust_sel(s->flags, &s->r, h_align);
>                 if (ret)
>                         return ret;
>                 v4l2_rect_set_min_size(&s->r, &vivid_min_rect);
>                 v4l2_rect_set_max_size(&s->r, &dev->sink_rect);
> +               s->r.height =3D rounddown(s->r.height, h_align);
>                 v4l2_rect_map_inside(&s->r, &dev->compose_bounds_out);
>                 s->r.top /=3D factor;
>                 s->r.height /=3D factor;
> @@ -760,7 +775,7 @@ int vivid_vid_out_s_selection(struct file *file, void=
 *priv, struct v4l2_selecti
>                         struct v4l2_rect min_rect =3D {
>                                 0, 0,
>                                 s->r.width / MAX_ZOOM,
> -                               s->r.height / MAX_ZOOM
> +                               roundup(s->r.height / MAX_ZOOM, vdiv)
>                         };
>
>                         v4l2_rect_set_min_size(&fmt, &min_rect);
> @@ -773,6 +788,7 @@ int vivid_vid_out_s_selection(struct file *file, void=
 *priv, struct v4l2_selecti
>                                 v4l2_rect_set_min_size(crop, &min_rect);
>                                 v4l2_rect_set_max_size(crop, &max_rect);
>                         }
> +                       v4l2_rect_map_inside(crop, &fmt);
>                         dev->fmt_out_rect =3D fmt;
>                 } else if (dev->has_crop_out) {
>                         struct v4l2_rect fmt =3D dev->fmt_out_rect;
> @@ -793,6 +809,19 @@ int vivid_vid_out_s_selection(struct file *file, voi=
d *priv, struct v4l2_selecti
>                         crop->height /=3D factor;
>                         v4l2_rect_map_inside(crop, &dev->fmt_out_rect);
>                 }
> +               for (p =3D 0; p < dev->fmt_out->buffers; p++) {
> +                       unsigned int min_bpl =3D
> +                               (dev->fmt_out_rect.width *
> +                                dev->fmt_out->bit_depth[p]) >> 3;
> +
> +                       if (dev->bytesperline_out[p] < min_bpl)
> +                               dev->bytesperline_out[p] =3D min_bpl;
> +               }
> +               for (p =3D dev->fmt_out->buffers; p < dev->fmt_out->plane=
s; p++)
> +                       dev->bytesperline_out[p] =3D
> +                               (dev->bytesperline_out[0] *
> +                                dev->fmt_out->bit_depth[p]) /
> +                               dev->fmt_out->bit_depth[0];
>                 s->r.top *=3D factor;
>                 s->r.height *=3D factor;
>                 *compose =3D s->r;
>
>
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> --
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
> Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' t=
o undo).
>
> See https://goo.gle/syzbot-ai-patches for information about AI-generated =
patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
>
> --
> You received this message because you are subscribed to the Google Groups=
 "syzkaller-upstream-moderation" group.
> To unsubscribe from this group and stop receiving emails from it, send an=
 email to syzkaller-upstream-moderation+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller=
-upstream-moderation/09b7d271-132f-4267-9d44-f9ef3ff91155%40mail.kernel.org=
.
