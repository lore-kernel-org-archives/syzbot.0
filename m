Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798131669;
	b=HKik7P1nS1pet9PrYyEv49YQw+IpY6FdZPDHE4ME8yo50SpDML76JO4vcktSCBe30IDR
	 UEBARk6zr50Xj33mdQNdWPoIcZWWcjOBztkWjSxloHQYCwEsQHCXXwCgkhj9V/ZT/QgAN
	 lgStd5VE4NwNYkBbor6u15LIgB8dKv8nmYIPX14tWjAUCO2MLycGOnz3QXTNXv2Y21RGk
	 flZlcF1Mevl+gsXzAaWbjK64Fh+nNv/rYKwrWrDCFLoQJthqpUFsJRKPDhgvA8cexd7nS
	 q1n9v/QA0MY6UtwJKD0KvJVI4M/U9vLXFGeILdskE/IcvKf3CiF4AZChcRhs3cTsw6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CKwAZCp0CuM56a2oAo7vGLBc8aJ8sNKYryMw4CXZ2Ng=;
	b=a6xwH90vMKQlF/lTa8p8wMgfds2MmBWLB73xZOdgmoKB9V6lyyNbAIgIVE9iCU7Bhkl+
	 zO3a8WirP6xKjr/G/QdNy/XuwSS2rZvXPiOQ+GMZA2kBL5Q/m7aByP18AeDjDuqnMR7hQ
	 ByBXPaepTqzffnWR36mVwAnNqa79Fu0Z33mNWoc/uyvN3y7JukZFQLpVHkYlVvRaqidjJ
	 JOpeMq8DecQJgNGrevuViJr2U0aUZ4rqXxNs04G8Ect7iwuLQnGSgR5lHMxqjxuke08Pe
	 UuQUHmM+GutkNd3/ZFqEbSDv5JLx84cvMJ3Js01MP+hKnOekSpglH3kbyyCD+h5PE9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YeaNUuBL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F905606A31A
	for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 17:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F905606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YeaNUuBL
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-716b58a4365so1657279eaf.3
        for <syzbot@lists.linux.dev>; Thu, 24 Dec 2026 09:01:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798131667; cv=none;
        d=google.com; s=arc-20260327;
        b=Mw7dG+UcTFjTfTkWfoX0pH+5G0+3gOjAnoTzW7aOw2cuTdw8T20hWvUYsRnp0Hc/Ld
         yCAZLx07xylPwM/dJhUfLNl10MdhfSKsehIwer4rE07mq8Vdkooyc+woJ8kUuhNudEPV
         5ve1PWVVbgl1bMZ3Exq7cTy55fhVfWDzqTAYfnJTb612sEKqfdYq5MSSKjwXp7uvPTSK
         quHHbLbLV0+sXgEfArYWLyDa1LlkTZwKcDGKrpTUvrGudBeXxjOAAmYYO/9/c7DOzA7U
         eJL0A1mMHas7VDfKPe/WWmCvFwBhq1lC+SeCd5Ua81haS8v4l/z+B40mNH0bhth/dxsz
         0iSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CKwAZCp0CuM56a2oAo7vGLBc8aJ8sNKYryMw4CXZ2Ng=;
        fh=BiNTbbxJugdCt/oul9fi2edBumLoS284bIwhmYliaAQ=;
        b=XerovRpcDZveltkkqcJMJq7z6YmS3B6HHPoQX37HHAd7WQxam5XPzYQqzUY6w5yFkD
         MzRHjAX4NR34gl13RWPG+AFqapftrgiEk/bOVpbRr+kRdIPl+wS4ggWS9hD6thia5w2x
         WZkR0w8CvYBGPUnrNKqoM8E6G0VMXEJY5IepcCJd4uygMGpzbXO7AdYk7nSMBhoIE1J9
         RmhXBJyPzu62AJVe0LaIYrRN7cxkQ118N8/Du64QOZbfIPMi0lADqa0sEHkxOb17dG6c
         PIhadLjbaMNhH8wJAoPa2IJuOBWpD8EV8r1xaND1QuBsGBOsEmxBubxoGj7m3dFGkNK2
         OqzQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798131667; x=1798736467; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CKwAZCp0CuM56a2oAo7vGLBc8aJ8sNKYryMw4CXZ2Ng=;
        b=YeaNUuBLcIlYet60ICBWtWj7Mwcp4yGT61/JeLwALmGkwtYKpeVfZIUxPCvwOxiRpE
         uJAK2Vn8Ae/KststGO8JJkOxqj/14XfOLnYTrJ+fvkKFmPjv/EW4xHccUE1jFmKkXwE0
         wvhKlsIi1y0hgA6xOo58bd4FZAoO+xqXLEND8BmGRksr2QzhZW8buLLJXsOwZ7WAumIR
         7mLwauDg9vPVAhMJJmUzvT4chVwRgBBCpq3ZbERjwMz8iYeXXDtVUszoD/z04IzE3gfv
         Tlw01DsdMsGgxQENdHvN4FTlV/Z/NrKY5CJ4LbE/XvRdxinNkGJS//TavO+4F1wo/wSu
         RZ9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131667; x=1798736467;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CKwAZCp0CuM56a2oAo7vGLBc8aJ8sNKYryMw4CXZ2Ng=;
        b=eP16r/Gedv0jdbs/HFbHGQZN6S6N9MU2VmpcoxrTQ3UakkJylwITH82DlNkOW4yRlq
         AjjVcS6G104zD4Jwr+sBClzzWbcAPqIbUzWfzA5jJgyBKW9NaMidQchyZQTXErHUljht
         stVHVsfE8mvUlkGOv8GsDr3jBAjhUs2Em+/ID0FIT9jozDQ1AkcvU0rGXt2LBAKvuqvo
         pMOfC8FJdYJIHfyS9lHdqDFiIfHxS3BELdT4dIoG82O7dQVMThET3lqjODJe5r2dCf8u
         7wGG4InSe5BDHXkQ5WHTvDpkQM5inK3uN8Q2RIm0KiUcqBHvNkcUjhieExrcY0NgYHhW
         eQwg==
X-Forwarded-Encrypted: i=1; AL+hErGxzxG6Ym0jS5HX+zJnZIl2cLlzeGCQP3+7NH2qvOcTEH7wm1U0cAWIMi2V4xAx0gP/Xx8cwbk=@lists.linux.dev
X-Gm-Message-State: AB4q+uH9nADiFe4RgCP0ltUIy9xskv8kZKfUQVQHTxAOL1PNT2PDRVvM
	j7XKUd50aAUSWmL1f6MUTsSaFJNB+TYaCCumA+uPYmWjfSmLUXr8sPTWqIM1VuhB8TW2GX8C3qM
	Zxi+WuKaqvx6cm1Wn4QwDE3jNp7GSMTy1ZFgEy8vL
X-Gm-Gg: AZFdTZfZNNpYtbnLSZPRx+/eENBsPRSrWHdImXFgZR00M1/sZw++KFhVftV3IvacJbS
	Fmf3LVVZr93Oy70NV4u7ZR5AzaPkrJiYgTklbvqaiMQsxck6uIXMYhgj87AZSBbXF/vPMZipm1A
	1qwul+ZhvxOyk+/aGMYNU4p2o/bHAxUgvRIz/d4Hm7IpjdsOeZRUa/YJ9HYZkKV/Y5AYX9vk/jn
	YR8At5ITiw09vHbQ5Dw6UZ0hzZ1l8gyYeN/NtUeTNU9b9Y37bJO7c6tXMawlj1eYhuWQz/cbgKK
	cbsf3AYUiIBXohnEDaRM1o2VAJIJcd1mOzIOxTH68KG+0zEBwwtPc5erQw4lIW+LAF6euLAv9+x
	KFN4QtnnLptfwL411zC3sHXJW/+NbmEaDzfSF66/fNvwM50mtzN0lRkkofqV21NG3lYyxy3jL6V
	3L9fvRhCPqkzXqA4Um/BJkqPSIP0VvfGF1Shd4AyXvVykM1Phi59YvrtoB9f+Ktg/jymVauU4F2
	GNCfnkt45RHwj7nBWzF9NNLDJX4VaY7
X-Received: by 2002:a05:6820:c2ce:10b0:715:10ef:578b with SMTP id
 006d021491bc7-73ac78c3284mr5775638eaf.62.1798131666898; Thu, 24 Dec 2026
 09:01:06 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <2e7efe0c-44c5-4307-b00c-0db1169d5296@mail.kernel.org>
In-Reply-To: <2e7efe0c-44c5-4307-b00c-0db1169d5296@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Thu, 24 Dec 2026 18:00:55 +0100
X-Gm-Features: Aa3M54rmALJtuASOvIiCib1elwZ8hAIQFcS6Bh5xDnAUhuGDylQaCsXm56WgKvc
Message-ID: <CANp29Y5UmR1TBzK2DM7sg_h=f25nZx5KC_4Pyb0U1-Ar2-BrGA@mail.gmail.com>
Subject: Re: [PATCH RFC v2] dm-table: do not overwrite t->type for empty
 request-based tables
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz upstream

On Thu, Dec 24, 2026 at 12:47=E2=80=AFPM syzbot <syzbot@kernel.org> wrote:
>
> In dm_table_determine_type(), the verify_rq_based path unconditionally
> overwrites t->type with live_table->type when the table has no underlying
> devices. If an empty request-based table (such as a multipath target with=
 0
> priority groups and the default request-based queue_mode) is loaded onto =
a
> mapped_device whose live table is bio-based (DM_TYPE_BIO_BASED or
> DM_TYPE_DAX_BIO_BASED), t->type is silently changed to the bio-based type=
.
> This bypasses the is_valid_type() check in table_load() and allows a
> request-based target instance to be bound to a bio-based mapped_device
> whose md->queue was never initialized via dm_mq_init_request_queue(),
> leaving md->queue->requeue_work and its embedded timer_list
> zero-initialized.
>
> When such a mismatched multipath table is suspended with
> dm_noflush_suspending() returning false, multipath_presuspend() calls
> queue_if_no_path() and process_queued_io_list(), which sees m->queue_mode
> =3D=3D DM_TYPE_REQUEST_BASED and invokes dm_mq_kick_requeue_list(). That
> reaches kblockd_mod_delayed_work_on() -> mod_delayed_work_on() ->
> __timer_delete() on the uninitialized timer_list, triggering an "ODEBUG:
> assert_init not available (active state 0)" warning. The same type mismat=
ch
> also causes memory corruption: dm_table_alloc_md_mempools() sizes the
> bio-based bio_set front pad from sizeof(struct dm_mpath_io) (the
> request-based ti->per_io_data_size) instead of
> multipath_per_bio_data_size(), while multipath_map_bio() uses
> multipath_per_bio_data_size(), so every mapped bio writes sizeof(struct
> dm_bio_details) bytes before the bio allocation. It would also allow a pu=
re
> request-based target without a .map callback to be loaded onto a bio-base=
d
> device.
>
> Remove the dm_get_live_table() lookup and t->type =3D live_table->type
> assignment from the list_empty(devices) branch under verify_rq_based,
> leaving only the early return 0. That inheritance was added by commit
> 6936c12cf809 ("dm table: fix 'all_blk_mq' inconsistency when an empty tab=
le
> is loaded") to preserve all_blk_mq and distinguish legacy from blk-mq
> request-based types; DM now has only a single request-based mode
> (DM_TYPE_REQUEST_BASED), and every path reaching verify_rq_based already
> has t->type set to DM_TYPE_REQUEST_BASED. Preserving t->type lets
> table_load() reject bio-based to request-based transitions with -EINVAL v=
ia
> is_valid_type(), while keeping the early return preserves legitimate empt=
y
> request-based tables using the non-immutable "error" target, which must
> skip the immutable target check (empty tables pass the iterate_devices
> check anyway). Dropping dm_get_live_table() and dm_put_live_table() also
> removes an unnecessary SRCU read-side critical section.
>
> Fixes: 6936c12cf809 ("dm table: fix 'all_blk_mq' inconsistency when an em=
pty table is loaded")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-3.8-flash syzbot
> Reported-by: syzbot+9cf2323736f7b184d7bd@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D9cf2323736f7b184d7bd
> Link: https://syzkaller.appspot.com/ai_job?id=3D67f48265-4d8e-4dff-b64e-1=
6a4d1432c7f
> To: "Alasdair Kergon" <agk@redhat.com>
> To: "Benjamin Marzinski" <bmarzins@redhat.com>
> To: <dm-devel@lists.linux.dev>
> To: "Mikulas Patocka" <mpatocka@redhat.com>
> To: "Mike Snitzer" <snitzer@kernel.org>
> To: "Mike Snitzer" <snitzer@redhat.com>
>
> ---
> v2:
> - No code changes.
> - Commit description: explicitly described the memory corruption where th=
e
> bio-based bio_set front pad is sized from sizeof(struct dm_mpath_io) whil=
e
> multipath_map_bio() uses multipath_per_bio_data_size(), writing
> sizeof(struct dm_bio_details) bytes before each mapped bio allocation.
> - Commit description: clarified that the early return for empty tables is
> needed for the non-immutable "error" target, not to skip the
> iterate_devices check.
>
> v1:
> https://lore.kernel.org/all/dafa5c81-f95a-4728-9819-aac273228d70@mail.ker=
nel.org/T/
> ---
> diff --git a/drivers/md/dm-table.c b/drivers/md/dm-table.c
> index 48f25ab6b..a95a0ecc0 100644
> --- a/drivers/md/dm-table.c
> +++ b/drivers/md/dm-table.c
> @@ -983,16 +983,8 @@ static int dm_table_determine_type(struct dm_table *=
t)
>                 return -EINVAL;
>         }
>
> -       if (list_empty(devices)) {
> -               int srcu_idx;
> -               struct dm_table *live_table =3D dm_get_live_table(t->md, =
&srcu_idx);
> -
> -               /* inherit live table's type */
> -               if (live_table)
> -                       t->type =3D live_table->type;
> -               dm_put_live_table(t->md, srcu_idx);
> +       if (list_empty(devices))
>                 return 0;
> -       }
>
>         ti =3D dm_table_get_immutable_target(t);
>         if (!ti) {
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
