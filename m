Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797460132;
	b=IAmV//BZVNj94bCFyAn6RsmZ4h7BmdmIcFoRetishL47/afosHLkvgwIiBDv6+CObnOs
	 8AVu6B4g3BYzlliOcsr7ZAY3ICTQjDP3lxnWOfWdVMFHhwNQEFWeNxoDq/h66UWpvNEez
	 0R9Jx/F1lP2pgA42c4TAySFbEf0USxi1JlqFTqMmjjxmtIdMUdfQa5yvOb9W0NB2koD4z
	 FFVDLJp1gfyFkhV9GS3vyq0HmQIVgnlYNYrTNmHW3TSE63yzCXtjVFVWQLROl/EgkXIuw
	 0wfJfxi+nHgnCW20R7QG3qAnNVIgZYQVrY1jMHTCNp4z3ivhYM4AUG63EZ9GTnBcCIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FYGacfOuB2ZN7AubqTzg9wfulJKRoDGOQ/TQPGIgdfk=;
	b=JS1O6xgRKCKTsEqgTfVTqLrUJQ5+UAXSgOJWTbyWcPuAR7ExbcfNzwt6cZ+to0WvZL6e
	 sRtseFHqotEToU2qvSp5ATCw+eFNE4BnZ27kEvFMsJXzOXwhxrD2JqvjZ49NEVISx5zjW
	 QYQlAvlthFRJTfWjFI/ZZRHVGzEKOrWkYHtiAIvLnbkqdDVCoIAvzOhl/5C9+rNCfWnT3
	 r7bf0e2hZr7bZxcLT6EXJuLfLYbfM3BLly6KiAd8hU2kwHTh2PKFY633nQ63dEzTt8ycF
	 NYl4Jtd+zVRU9ZIT6zzzHlTBiWKi+njTk4r0EE3hETul77vvpa638qceawC084umruA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KuHke4jP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3263E606A31D
	for <syzbot@lists.linux.dev>; Wed, 16 Dec 2026 22:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3263E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KuHke4jP
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-865e37abe77so21191a34.2
        for <syzbot@lists.linux.dev>; Wed, 16 Dec 2026 14:28:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797460131; cv=none;
        d=google.com; s=arc-20260327;
        b=HOD97PMIpbxVVa3URMTbBmB5C107fr28Al23KWsFhj+ts79cZ8kpoQhMN977rcXQ5c
         GdNlHzihkSz5zmLO6rz/M9LwTbP21wHkxBUVl8WRsx98fMI926Eu2ysOpo3BaWT/xNYD
         4/Uwqw6BlR87m+VQWzFMSjY/3+yGFbAuGyOmo0wCVz+TVCBjsAIHx/laB/mbuCGhAxFY
         X4IC9SUvXyjAzm45vtsajWhuZmwrlSonOMBuKi9QVmxHTVw++AKoCUteqN0KeA3ImiyZ
         dgkPbJI9OoRWsnyY8Pg1WUpEN2iR/iwR1/deRqc1+KXjsqLwcO1E3+A4VQ6h6jKIPJqp
         4O7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FYGacfOuB2ZN7AubqTzg9wfulJKRoDGOQ/TQPGIgdfk=;
        fh=GG+Gz5ifT5bgzhAx5x1m1nU33j7m4p/i2d96i/D9JuM=;
        b=f9vC0QDYfWDzGX9tmWQbOR+gw6cf85cNvRd2ioHIAQN0QW4vr8PWHmyp/nRkVUMCUx
         etr4jdU4i4jNQ7iqaWjbyeU6I2n0RnOttk43jmgLSf4YH2TAnS5IT+uwwzBAE/QhcHYO
         /jsiyzpq0shb9F0LOwNSEGNB635O/mlgkw6ZWk1XiGJ1OI2xXgQTWXGAecYiQXLpJq7G
         GiCpqslQffb5gi+aVqOIdOhEYMuCVVMByJjSOG5yUOnBuX7XzjpEnRomx8RbZLlJZlki
         8NObecqABSGdqBXZFIgIOto/Tggad9GiHjUnD3/sTn+qILSA+jRyaEAjbVeBWkfPyMOg
         9YJQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797460131; x=1798064931; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FYGacfOuB2ZN7AubqTzg9wfulJKRoDGOQ/TQPGIgdfk=;
        b=KuHke4jPCAf//vDzsG8lee3pBFJ7xsdZqG+NATl2FupY4YjeRSpa9qJPa3/Z7zWodz
         oZE5BtkhsJotXVY4OMPEpY4DmYU+J9lubORRAi2rLdSTQfsSOuTx6ik6w4vVKBs3GzmJ
         fBuU7ncPu+8VKjGeso4AnGgB1qEXmUUY2M5vk4vq49VLS13kFaZZYFeEoXRZmu0GxzKi
         4gdalOmh5xxplTEWKXHxgr+vfDv7hxdbcxi1NJsKVBPShCBXc8pQa1r59h8dgJ9Br/HK
         R/cMaH59ayLj+nm+aJgOcr29wAF7oglpbEYYxQe4XhhwDCn+zCXraXzgV0cWO05DawEP
         uFlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797460131; x=1798064931;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FYGacfOuB2ZN7AubqTzg9wfulJKRoDGOQ/TQPGIgdfk=;
        b=ejH3aW+azZ9KfDwcVv+ZCw+TrKAGany3atPMuvdl4+8twsWO9EAexPvI6Yn57oV619
         KZGOblJJUyDqSi08MTQClrvZqA7sTtIuIx5ewTywtLAhSx3UWNbjupy14v4WL3JPmH68
         PdUjP1+moTtSBliKrqdnmVoxmr4g4PkLZItJDWJWcrgY/yS+TCvmNLjhBjkW1iNGQgZX
         CbjaSY//cTuXJUG2Z6yUzMWDiOUzwexgjHl4+NY/usruIBzOF2VbKZnCEi3kAXqUBT0K
         xlJq1F7ttdXoPJVrviyoBU9i/gQ4YpqrWClubpZl9VhR0Jb/gD9ZAFlyI2Jx2IRQWwef
         NJWA==
X-Forwarded-Encrypted: i=1; AL+hErFcJdCyAdn5t0vG4Zw399vLn65ymwuyt2ceGMOmPb5Rm1FQe8CGpmLk6+wKUBR5tQ37iItQkS0=@lists.linux.dev
X-Gm-Message-State: AB4q+uGc+WdYAHeh2cMFCbP7VfSHkWVjnbkhdwR57XAfLHIOzjeFqMG2
	WqEDiN8djduQyDHhbpiut997e5DvPj1523i13T3jfrFHOw9nTMGUf6NvfoaSWqFUI31OLrmw94j
	qUnT0iq1oSMkbkDCJ/te7ZlVHkpKpIqJUaibhvs1iBiEGepWs1wHdZ0xm9wU=
X-Gm-Gg: AZFdTZemmcFgfmxyUNEKmLrgSw00o9GZaHzSIi5aSnlaENwxRK48B7IpCP/MSEFcOR+
	hMm1H840rn9TwGpxqzzNU8BM9UeK+2dUMXGehlrG7W00JT+JgGZCkGq2YyZyX4zjNYl41UpQ2gD
	IYzt5+aYOKbBG5o4H+GVRlOMnf4tG5Xd7oVn6P3ary0MStxDXOjj6X0isCoeZ5VZkscgnotaUHB
	tqtdwCgIIcVOWY6DZbHoDhc9hF18FZ1maP56bROPY7Ee9Z0Iyx4p0ZUDIkkwdspk0JekZZOAt12
	zZFFZxdfOM9WLiC3rWpY6ZRvEBK5arNo8SpY3soFaJ/NPQ8p7dehGSc6UAgO7Ni/F1CE8r4RHdl
	21vmEymKIVwUq5dXYFUHKmsas5poOXJPG6k99gFo+AeGFfDMOtOqw+jsh9s7HXIHtTrp9zogfwl
	z8CPZQNJ08toVfaBUbW8nwA7hUo2aD1IbLNjxtuD8Im3Pt2gj1x0OJvOK4jkcTg9sazsLlv+pW7
	kAxt3v5aebZGJGIeAeXu75uPMsLig==
X-Received: by 2002:a05:6830:82ee:b0:85c:4897:f2ff with SMTP id
 46e09a7af769-866304e6466mr3054a34.25.1797460130703; Wed, 16 Dec 2026 14:28:50
 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <80328a0d-0729-4d41-820d-d696549783fb@mail.kernel.org>
In-Reply-To: <80328a0d-0729-4d41-820d-d696549783fb@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Wed, 16 Dec 2026 23:28:39 +0100
X-Gm-Features: Aa3M54pFrYTWHbt0hOeY2Kzg98BjIj_E8dXdc1SLaik-rwBJYHH2DeSxtH7s7wY
Message-ID: <CANp29Y514PCdW=vxm7v4yQh7fZNarMcoAAdVURavmzGx3fDL6w@mail.gmail.com>
Subject: Re: [PATCH RFC] dm-snapshot: fix double vfree on alloc_area() failure
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz hold

On Wed, Dec 16, 2026 at 11:13=E2=80=AFPM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> In drivers/md/dm-snap-persistent.c, alloc_area() allocates three
> chunk-sized metadata buffers (ps->area, ps->zero_area, and ps->header_are=
a)
> using vmalloc() and vzalloc(). Previously, it stored each pointer directl=
y
> in struct pstore as it was allocated, and on failure of the second or thi=
rd
> allocation, the error path called vfree() on the earlier allocations
> without resetting those fields in struct pstore to NULL. When
> snapshot_ctr() subsequently fails and tears down the exception store via
> dm_exception_store_destroy() and persistent_dtr(), free_area() calls
> vfree() on all three fields, performing a double vfree() and triggering a
> "Trying to vfree() nonexistent vm area" warning in vfree().
>
> Stage the three allocations in local variables in alloc_area() and assign
> ps->area, ps->zero_area, and ps->header_area only after all three succeed=
.
> On failure, free the already-allocated local pointers and leave the field=
s
> in struct pstore untouched so they remain NULL (as initialized in
> persistent_ctr() or cleared by free_area() before the second call in
> read_header()), making subsequent cleanup in persistent_dtr() safe.
>
> Fixes: 7c9e6c17325f ("dm exception store: refactor zero_area")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon syzbot
> Reported-by: syzbot+a3ccc404fc43622ae50d@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Da3ccc404fc43622ae50d
> Link: https://syzkaller.appspot.com/ai_job?id=3D974611ec-08c7-4bef-880c-c=
4128b5643fa
> To: "Alasdair Kergon" <agk@redhat.com>
> To: "Benjamin Marzinski" <bmarzins@redhat.com>
> To: <dm-devel@lists.linux.dev>
> To: "Mikulas Patocka" <mpatocka@redhat.com>
> To: "Mike Snitzer" <snitzer@kernel.org>
>
> ---
> diff --git a/drivers/md/dm-snap-persistent.c b/drivers/md/dm-snap-persist=
ent.c
> index b587ee733..2187d0a80 100644
> --- a/drivers/md/dm-snap-persistent.c
> +++ b/drivers/md/dm-snap-persistent.c
> @@ -171,6 +171,7 @@ static int alloc_area(struct pstore *ps)
>  {
>         int r =3D -ENOMEM;
>         size_t len;
> +       void *area, *zero_area, *header_area;
>
>         len =3D ps->store->chunk_size << SECTOR_SHIFT;
>
> @@ -178,25 +179,29 @@ static int alloc_area(struct pstore *ps)
>          * Allocate the chunk_size block of memory that will hold
>          * a single metadata area.
>          */
> -       ps->area =3D vmalloc(len);
> -       if (!ps->area)
> +       area =3D vmalloc(len);
> +       if (!area)
>                 goto err_area;
>
> -       ps->zero_area =3D vzalloc(len);
> -       if (!ps->zero_area)
> +       zero_area =3D vzalloc(len);
> +       if (!zero_area)
>                 goto err_zero_area;
>
> -       ps->header_area =3D vmalloc(len);
> -       if (!ps->header_area)
> +       header_area =3D vmalloc(len);
> +       if (!header_area)
>                 goto err_header_area;
>
> +       ps->area =3D area;
> +       ps->zero_area =3D zero_area;
> +       ps->header_area =3D header_area;
> +
>         return 0;
>
>  err_header_area:
> -       vfree(ps->zero_area);
> +       vfree(zero_area);
>
>  err_zero_area:
> -       vfree(ps->area);
> +       vfree(area);
>
>  err_area:
>         return r;
>
>
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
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
-upstream-moderation/80328a0d-0729-4d41-820d-d696549783fb%40mail.kernel.org=
.
