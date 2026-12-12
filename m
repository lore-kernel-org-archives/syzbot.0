Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797068096;
	b=hVPOzfh0aIs0mwwaoWpwEmHWzoX32YRp+nvs9jrbGCy1uCHaP8lIl0KNnc4rYIYK82ci
	 g0uZozxg8PGDzzcz86rn7H/l3TQeEF0LK2cQK3wWVP73O8xxdk2Hs3U5F/K6lCTNoo1kT
	 3clz78/7Wz5CqsGlM4vIHhw2yNJ0H1q29rH/Uo6TSocYr9LIv3WoYei/eLxqbPtTjCoBj
	 WkNKTrCanDkqXUyBNd3Kl2CX23DGyIPiarWjCS1qQNKMd8bOTm4QmptWb29SULi3BT7ss
	 MYc69ZA4gM+geaEVDhdmX8XMThlRoZJ/VGBtmqSG/pC3IyhJWMPOnqp2uxQY0UO2+Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797068096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=77/dhnXzBLLvA8jFKFm0C/oLhFZ/UvEyWKj578QZFR8=;
	b=PXsnuTbOSy3gphGFTrxp1MSsVpKXomV/FObGM+ZlKxYc7ZXpuicDmKllr4TWtVQl9fc0
	 8VRvPjmzyeSSR5wz655xQwRa2hCd3gPhEgS+z++ZV8MWu4jvkJYIoixup3t/+Id9VSOft
	 GbF5rXvqFtAMLIdD3SVfyrQolFZVJHudsUX//lOlACaRJK042TVKzYpLNPohW7vNaCSwQ
	 DslSTXrhadenQ2CCyFLN/cAX48UErleoLELJmnubJ+tGL11NvxEX3MVihT372pxuepNSZ
	 qmMG+O0oxCJFo0oqh+6BcN7MSeWaeINyYFdcNKeTTrU30sJMloXKD228iU/fyNYJ6Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYjGZ24z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E192606A31A
	for <syzbot@lists.linux.dev>; Sat, 12 Dec 2026 09:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E192606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYjGZ24z
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-6e560e00a86so1028789eaf.1
        for <syzbot@lists.linux.dev>; Sat, 12 Dec 2026 01:34:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797068095; cv=none;
        d=google.com; s=arc-20260327;
        b=QkKaalxV+qME0AhV+M5wINLcBwi6JdS4jPZkazXqoojMUJg8LoLsYIq9mBt+1U9Wfw
         Udpolu0uNBmSraeaS24j7wsmdojLdMQZ7n4JnZ9pNq3UXgU5KpVYWGNYhdhF7m0mtjmP
         vm89v5VzRihez7psvd2qYfhPp96hi7Rem5lg2tcS6ikKPXisml+vBcLNsVbW+rC+rfHe
         t9liruRqpqSK1IxipcxurGTfYYH2uR26ml7IdRTKVYKZ+X9Dm2wkbGCeUuk4ArVluFac
         40IteoChuJkYo4QR5zeyb1L7lOfTXq9F+PFwjTRKq2a0hxBzUu+3rVInSfaK1lWX9pI7
         u5FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=77/dhnXzBLLvA8jFKFm0C/oLhFZ/UvEyWKj578QZFR8=;
        fh=NkpMxUrGmk0C0CSes1j7Tq/6r7ApKTNRWWe3ZBu1Pjs=;
        b=B/qDWzvHCVyMSZui4leteHfGTcrjg1rgIYcKHKJIseIOVlYqPDCiNSfXAx8WGyB9fK
         4lLAJA0yi83moV6+j6XDCt9z9cU9GhRrfUhQ1qxVORa6MPBaa3g2zOSJm6h8eZtaHTMm
         3S6RlFzxmKeWOkoqTwnSDtGx2c623H6MgZkJsKPZsYBSiB/eF6ZvX0Gqq9L5p+Mc+imZ
         7Gd/1Pi54fPWt1ktKB/D/rWTDl2CUN3t8djer8jDobME8XYn/Dp0vDt8iMmM7T9hnU3f
         qJx4k8HCh856rzkdT1o/h+8yqwPNpyG+BcArMWo1RS2IqfrgJ9G1H2hJkJUXVABK/BTi
         Qwfw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797068095; x=1797672895; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=77/dhnXzBLLvA8jFKFm0C/oLhFZ/UvEyWKj578QZFR8=;
        b=lYjGZ24zVHXcJ5xGm3JoFENyZ5HScccd1sLFawPd8eXYqJNf3vRf3V7jO8YR0M72g0
         G2x1YYt9sFYcoTkocqMC8JJqlevfA3bEzs+eefFh7Ay5KbfEU7Hf2+GG/9UdQSwRIyJo
         PftvLqP7cEAHTEzf+/aXgrEC9cubac11xWxQcqLFORYYNePBfnc0z4PSHOZUVVeLzZRu
         fnfzYrrbHnQwAZ2+01GUXohJwZflaXN0j0fFh0I4SCmr3fFL+1JqK/c3GVR2R6Qb5qv+
         aD7DZEDiktUtpYrPxerr8m6/OmJen0qkp2qQOcvJ3iHEcVu/05Xjhn6y0SsYDz8CZ3WX
         Sw5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797068095; x=1797672895;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77/dhnXzBLLvA8jFKFm0C/oLhFZ/UvEyWKj578QZFR8=;
        b=CgL0GYKbk140d/3Qre2k18GIG/h+LvAerNvclWpFL38zXT3Kza8t3dFYT4zsWBNMEo
         wJ4DTGGNdNIM1I9Uxft1TUYPgAilXbOVdhxOoNrtolOOPxQU6rfMRQPdO3JHQgYDRQsI
         QlOY4q2BlWph3wnHiTOELAdPr+D5Yt9i/NJqKSpw2lAvfBZbkCU7Eo+2gnxklzhHesbJ
         j96KyoRR/Y6UKpf/pUeGes9+aSE/w7LJ0ZWVnLx63jHnvtiqmMtzs8LjEG2643LvZXKW
         AGal1guZ9rSnYoCvDeocniPKtCaCO3Z8IpdPZ71FKE14LoyXku4xQmfvCMavMFcY6eLC
         UZyA==
X-Forwarded-Encrypted: i=1; AL+hErHAgWo8Ww2ZsTO2vLrSXJno5oo4zaOXfNinpzxdNDupAu8LakrKge8BfplIXnrV9He5mVzI4TA=@lists.linux.dev
X-Gm-Message-State: APuU4Z9T++vcl2qYmDD8mEwC8QSHckLJ1BKNnlNOuS5uwY2xXZFDyKb2
	BYh3dcvg/7Sl/RSMhZRhF2GslgH4vTePRnmn3AttN930/azAMKclvi89NxpsVt9xO/iMlvXPLja
	DCWcIk7HWJC3LJjUJTT6HFcOiugxqO+AKJSuBNjAr
X-Gm-Gg: AZFdTZeT9u2nmKxYF9+hb3ghd9essbwmIYSJpq75HBXkCoMB/qkJe3IF7Ii8FEXFLL3
	4svso4+ulBIt2kZjwHQWZElJhnpXnSWW4e/APydbm7ksneI1Zd73dKWFotVulE2nMVlmWNWVvfG
	tdPdUMRynlTF2Ua3A/8aVtvlfIMTITZp4bwXcxwLQzyJ0dyjG/s5j3Ly0HAASbGlvoHAZQvp433
	bEfrXV2tGbHhChX/48uhCkh6o0oyFcrx2m/IXjkVWlkOBgcY1+Twp+GbY56EAVdoEo6i8KyPWHT
	ToSW6wlJpZkKV3ZdWwMR8V1/0IiPhSAAuM5A2s1nL+C6Onn5X+IZc7gvy79AMkUSr9TTUexI/lv
	xNdSpkRVkEHlanhm0+Wsb474aouZ4UDmE79hIzuwqYuBkV6b0EwyNEjc25OwFJM+0JTTaFr7LCK
	q4MyiIBZ9IslI4UHeScmRp/bhhOI4qgydMj/nrNxwWTmLV/1vIwso9+h/Ed5NNMpjNIGYB8BIMp
	1HiM+JwT8QixNyxONHN5kIsfOrWSQ==
X-Received: by 2002:a05:6820:1690:b0:71b:c1a8:d01a with SMTP id
 006d021491bc7-71c5fb9c035mr1001905eaf.31.1797068094910; Sat, 12 Dec 2026
 01:34:54 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <68d8016f-dcd8-432d-a29f-c377ef0d5d2c@mail.kernel.org>
In-Reply-To: <68d8016f-dcd8-432d-a29f-c377ef0d5d2c@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Sat, 12 Dec 2026 10:34:42 +0100
X-Gm-Features: Aa3M54oehj3U6xv4jEvmE4-GfBxV39LdZM71Nn2MtmXkjx-0OzcTetqiKNmkC1U
Message-ID: <CANp29Y76RBzVT+sMcPj9yw+whUsY0baSD9zg5aemY5oqzAWutQ@mail.gmail.com>
Subject: Re: [PATCH RFC] media: dvb-core: fix dangling feed->ts pointer on
 start failure
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz hold


On Sat, Dec 12, 2026 at 7:06=E2=80=AFAM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> In dvb_dmxdev_start_feed(), allocate_ts_feed() previously wrote the
> allocated TS feed directly into feed->ts before tsfeed->set() and
> tsfeed->start_filtering() were called. If either call failed,
> release_ts_feed() marked the demux feed slot as DMX_STATE_FREE without
> clearing feed->ts. In addition, dvbdmx_allocate_ts_feed() assigned *ts_fe=
ed
> before calling dvb_dmx_filter_alloc(), leaving *ts_feed pointing to a fre=
ed
> slot if filter allocation failed, and dvb_dmxdev_filter_start() called
> dvb_dmxdev_filter_stop() on error, which returned immediately because
> filter->state was still DMXDEV_STATE_SET.
>
> As a result, a failed PES filter start left a dangling feed->ts pointer o=
n
> filter->feed.ts while the underlying dvb_demux_feed and dvb_demux_filter
> could be reallocated to another filter, such as a section filter. A
> subsequent DMX_REMOVE_PID ioctl on the PES filter saw filter->state >=3D
> DMXDEV_STATE_SET and feed->ts !=3D NULL, causing dvb_dmxdev_remove_pid() =
to
> invoke stop_filtering() and release_ts_feed() on the active section feed.
> Once that slot was reused again, closing the filters triggered a double
> release and a NULL-pointer dereference (stack segment fault under KASAN) =
in
> dmx_section_feed_release_filter().
>
> Move dvb_dmx_filter_alloc() in dvbdmx_allocate_ts_feed() before modifying
> feed fields or writing *ts_feed so an allocation failure leaves *ts_feed
> untouched. Stage the TS feed in a local variable in dvb_dmxdev_start_feed=
()
> and assign feed->ts only after allocation, set(), and start_filtering() a=
ll
> succeed. Finally, on a DMXDEV_TYPE_PES failure in
> dvb_dmxdev_filter_start(), unwind previously started feeds in reverse
> order, stopping, releasing, and clearing feed->ts on each instead of
> calling dvb_dmxdev_filter_stop().
>
> Fixes: 1cb662a31449 ("V4L/DVB (12275): Add two new ioctls: DMX_ADD_PID an=
d DMX_REMOVE_PID")
> Assisted-by: Gemini:gemini-4-hydrogen Gemini:gemini-4-carbon Gemini:gemin=
i-3.8-flash syzbot
> Reported-by: syzbot+0529a977539b72cc00f1@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D0529a977539b72cc00f1
> Link: https://syzkaller.appspot.com/ai_job?id=3D4e7d24c3-7051-4d0b-8dd3-d=
a64dc6115ca
> To: <linux-media@vger.kernel.org>
> To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
> To: "Andreas Oberritter" <obi@linuxtv.org>
> Cc: "Hans Verkuil" <hverkuil@kernel.org>
> Cc: "Rituparna Warwatkar" <rwarwatkar@gmail.com>
>
> ---
> diff --git a/drivers/media/dvb-core/dmxdev.c b/drivers/media/dvb-core/dmx=
dev.c
> index 6a825d9ba..26afa7902 100644
> --- a/drivers/media/dvb-core/dmxdev.c
> +++ b/drivers/media/dvb-core/dmxdev.c
> @@ -622,7 +622,7 @@ static int dvb_dmxdev_start_feed(struct dmxdev *dmxde=
v,
>         int ret;
>         int ts_type;
>         enum dmx_ts_pes ts_pes;
> -       struct dmx_ts_feed *tsfeed;
> +       struct dmx_ts_feed *tsfeed =3D NULL;
>
>         feed->ts =3D NULL;
>         otype =3D para->output;
> @@ -641,12 +641,11 @@ static int dvb_dmxdev_start_feed(struct dmxdev *dmx=
dev,
>         else if (otype =3D=3D DMX_OUT_TAP)
>                 ts_type |=3D TS_PACKET | TS_DEMUX | TS_PAYLOAD_ONLY;
>
> -       ret =3D dmxdev->demux->allocate_ts_feed(dmxdev->demux, &feed->ts,
> +       ret =3D dmxdev->demux->allocate_ts_feed(dmxdev->demux, &tsfeed,
>                                               dvb_dmxdev_ts_callback);
>         if (ret < 0)
>                 return ret;
>
> -       tsfeed =3D feed->ts;
>         tsfeed->priv =3D filter;
>
>         ret =3D tsfeed->set(tsfeed, feed->pid, ts_type, ts_pes, timeout);
> @@ -661,6 +660,7 @@ static int dvb_dmxdev_start_feed(struct dmxdev *dmxde=
v,
>                 return ret;
>         }
>
> +       feed->ts =3D tsfeed;
>         return 0;
>  }
>
> @@ -768,7 +768,14 @@ static int dvb_dmxdev_filter_start(struct dmxdev_fil=
ter *filter)
>                 list_for_each_entry(feed, &filter->feed.ts, next) {
>                         ret =3D dvb_dmxdev_start_feed(dmxdev, filter, fee=
d);
>                         if (ret < 0) {
> -                               dvb_dmxdev_filter_stop(filter);
> +                               list_for_each_entry_continue_reverse(feed=
,
> +                                                                    &fil=
ter->feed.ts,
> +                                                                    next=
) {
> +                                       feed->ts->stop_filtering(feed->ts=
);
> +                                       dmxdev->demux->release_ts_feed(dm=
xdev->demux,
> +                                                                      fe=
ed->ts);
> +                                       feed->ts =3D NULL;
> +                               }
>                                 return ret;
>                         }
>                 }
> diff --git a/drivers/media/dvb-core/dvb_demux.c b/drivers/media/dvb-core/=
dvb_demux.c
> index 290fc7961..4c7d6f9a2 100644
> --- a/drivers/media/dvb-core/dvb_demux.c
> +++ b/drivers/media/dvb-core/dvb_demux.c
> @@ -804,6 +804,13 @@ static int dvbdmx_allocate_ts_feed(struct dmx_demux =
*dmx,
>                 return -EBUSY;
>         }
>
> +       feed->filter =3D dvb_dmx_filter_alloc(demux);
> +       if (!feed->filter) {
> +               feed->state =3D DMX_STATE_FREE;
> +               mutex_unlock(&demux->mutex);
> +               return -EBUSY;
> +       }
> +
>         feed->type =3D DMX_TYPE_TS;
>         feed->cb.ts =3D callback;
>         feed->demux =3D demux;
> @@ -819,13 +826,6 @@ static int dvbdmx_allocate_ts_feed(struct dmx_demux =
*dmx,
>         (*ts_feed)->stop_filtering =3D dmx_ts_feed_stop_filtering;
>         (*ts_feed)->set =3D dmx_ts_feed_set;
>
> -       feed->filter =3D dvb_dmx_filter_alloc(demux);
> -       if (!feed->filter) {
> -               feed->state =3D DMX_STATE_FREE;
> -               mutex_unlock(&demux->mutex);
> -               return -EBUSY;
> -       }
> -
>         feed->filter->type =3D DMX_TYPE_TS;
>         feed->filter->feed =3D feed;
>         feed->filter->state =3D DMX_STATE_READY;
>
>
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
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
-upstream-moderation/68d8016f-dcd8-432d-a29f-c377ef0d5d2c%40mail.kernel.org=
.
